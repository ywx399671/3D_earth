@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8000
where python >nul 2>nul
if %errorlevel%==0 (
  echo 正在用 Python 启动本地服务器： http://localhost:%PORT%
  start "" http://localhost:%PORT%
  python -m http.server %PORT%
  goto :eof
)
where py >nul 2>nul
if %errorlevel%==0 (
  echo 正在用 Python 启动本地服务器： http://localhost:%PORT%
  start "" http://localhost:%PORT%
  py -m http.server %PORT%
  goto :eof
)
where npx >nul 2>nul
if %errorlevel%==0 (
  echo 正在用 Node.js 启动本地服务器： http://localhost:%PORT%
  start "" http://localhost:%PORT%
  npx --yes serve -l %PORT% .
  goto :eof
)
echo 没有找到 Python 或 Node.js，请先安装其中一个，或看“启动说明.txt”里的其他方法。
pause
