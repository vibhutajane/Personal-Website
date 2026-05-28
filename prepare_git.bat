@echo off
set /p commit_msg="Enter your commit message: "

REM Safety Net: If no message is typed, apply a default one
if "%commit_msg%"=="" set commit_msg=Quick safe-point update

git add .
git commit -m "%commit_msg%"
git push -u origin main

echo.
echo --------------------------------------------------
echo  🚀 Success! Your code has been launched to GitHub.
echo --------------------------------------------------
echo.

git status
echo.

REM Keeps the window open so you can see the status if double-clicked
pause