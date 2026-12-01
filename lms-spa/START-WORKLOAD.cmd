@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Install Node.js 24 or newer, then run this file again.
  pause
  exit /b 1
)
if not exist node_modules\exceljs (
  call npm ci
  if errorlevel 1 (
    pause
    exit /b 1
  )
)
if exist .env (
  echo Starting LMS using .env settings.
  echo Open the APP_ORIGIN address in .env after the server starts.
  node --env-file=.env server/server.mjs
) else (
  set PORT=4178
  set HOST=127.0.0.1
  set APP_ORIGIN=http://127.0.0.1:4178
  set WORKLOAD_FILE=%USERPROFILE%\Downloads\B-Tsagiin-Tootsoo.xlsx
  if not exist "%USERPROFILE%\Downloads\B-Tsagiin-Tootsoo.xlsx" (
    echo Put B-Tsagiin-Tootsoo.xlsx in Downloads, or configure WORKLOAD_FILE in .env.
    pause
    exit /b 1
  )
  echo Open http://127.0.0.1:4178/#/workload after the server starts.
  node server/server.mjs
)
pause
