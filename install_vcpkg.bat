@echo off
REM 安装脚本：install_vcpkg.bat
REM 请确保在 DockerTest/share/ 目录下运行此脚本

echo 步骤1: 克隆 vcpkg 仓库...
if not exist vcpkg (
    git clone https://github.com/Microsoft/vcpkg.git
) else (
    echo vcpkg 目录已存在，跳过克隆。
)

cd vcpkg
echo 步骤2: 引导安装 vcpkg 可执行文件...
.\bootstrap-vcpkg.bat

echo 步骤3: 执行清单模式安装，依赖库将安装在当前目录...
.\vcpkg install --triplet x64-windows

cd ..
echo 安装完成！
echo vcpkg 可执行文件位于：%cd%\vcpkg\vcpkg.exe
echo 库将安装在：%cd%\vcpkg\installed\x64-windows\
pause