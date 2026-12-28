@echo off
setlocal
title Cal Ledger Launcher
echo ========================================================
echo       CAL LEDGER - CUSTOMER BALANCE ^& STATEMENT APP
echo ========================================================

cd /d "%~dp0python dev"

:: Detect working Python command (avoids Windows Store stub)
set "PY_CMD="
py --version >nul 2>&1
if not errorlevel 1 (
    set "PY_CMD=py"
) else (
    python --version >nul 2>&1
    if not errorlevel 1 (
        set "PY_CMD=python"
    )
)

if "%PY_CMD%"=="" (
    echo [ERROR] Python was not found on this computer.
    echo Please install Python from https://www.python.org/downloads/
    pause
    exit /b 1
)

echo Using Python: %PY_CMD%

:: Check if server is already running on port 8000
netstat -ano | findstr ":8000 " | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 (
    echo Server is already running on http://localhost:8000
    start "" "http://localhost:8000"
    exit /b 0
)

echo Starting local server and opening app in browser...
start "Cal Ledger Server" /min %PY_CMD% -u server.py

timeout /t 2 /nobreak >nul
start "" "http://localhost:8000"

exit /b 0
