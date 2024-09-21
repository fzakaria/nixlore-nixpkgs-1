From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsysmon: remove procps dep and dynamically link spdlog
Date: Sat, 21 Sep 2024 22:59:19 +0000
Message-ID: <343608.patch.ed0c00f8abc1@nixpkgs.nixlore.dev>
In-Reply-To: <343608@nixpkgs.nixlore.dev>
References: <343608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343608/commits/ed0c00f8abc1482640398e26a59d3abea81c47da
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsysmon/dependencies.patch    | 14 ------
 .../ws/wsysmon/fix-deps-and-add-install.patch | 43 +++++++++++++++++++
 pkgs/by-name/ws/wsysmon/install.patch         | 14 ------
 pkgs/by-name/ws/wsysmon/package.nix           | 34 +++++++--------
 4 files changed, 58 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/ws/wsysmon/dependencies.patch
 create mode 100644 pkgs/by-name/ws/wsysmon/fix-deps-and-add-install.patch
 delete mode 100644 pkgs/by-name/ws/wsysmon/install.patch

diff --git a/pkgs/by-name/ws/wsysmon/dependencies.patch b/pkgs/by-name/ws/wsysmon/dependencies.patch
deleted file mode 100644
index cc0a2fc709eb..000000000000
--- a/pkgs/by-name/ws/wsysmon/dependencies.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 31e8048..1eec936 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -7,8 +7,7 @@ include(FetchContent)
- 
- FetchContent_Declare(
-         spdlog
--        GIT_REPOSITORY https://github.com/gabime/spdlog.git
--        GIT_TAG v1.10.0
-+        SOURCE_DIR @spdlog_src@
- )
- FetchContent_MakeAvailable(spdlog)
- 
diff --git a/pkgs/by-name/ws/wsysmon/fix-deps-and-add-install.patch b/pkgs/by-name/ws/wsysmon/fix-deps-and-add-install.patch
new file mode 100644
index 000000000000..bf295b8483ff
--- /dev/null
+++ b/pkgs/by-name/ws/wsysmon/fix-deps-and-add-install.patch
@@ -0,0 +1,43 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 31e8048..b21f6f4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -5,12 +5,7 @@ set(CMAKE_CXX_STANDARD 17)
+ find_package(PkgConfig)
+ include(FetchContent)
+ 
+-FetchContent_Declare(
+-        spdlog
+-        GIT_REPOSITORY https://github.com/gabime/spdlog.git
+-        GIT_TAG v1.10.0
+-)
+-FetchContent_MakeAvailable(spdlog)
++find_package(spdlog REQUIRED)
+ 
+ pkg_check_modules(GTKMM REQUIRED gtkmm-3.0)
+ find_package(X11 REQUIRED)
+@@ -19,4 +14,10 @@ link_directories(${GTKMM_LIBRARY_DIRS})
+ include_directories(${GTKMM_INCLUDE_DIRS} ${X11_INCLUDE_DIR})
+ 
+ add_executable(WSysMon src/main.cpp src/ui/MainWindow.cpp src/ui/widgets/GraphWidget.cpp src/ui/widgets/PerformanceButton.cpp src/ui/views/ProcessesView.cpp src/ui/views/PerformanceView.cpp src/ui/views/performance/PerformanceCPUView.cpp src/ui/views/performance/PerformanceGPUView.cpp src/ui/views/performance/PerformanceNetworkView.cpp src/ui/views/performance/PerformanceRAMView.cpp src/utils/DispatcherThread.cpp src/utils/UnitConverter.cpp src/utils/X11Utils.cpp src/api/process/ProcessManager.cpp src/api/process/ProcessNode.cpp src/api/linux/ProcessesApi.cpp src/api/linux/GPUApi.cpp src/api/linux/NetworkApi.cpp src/api/linux/SystemInfoApi.cpp src/api/DiskApi.h src/api/linux/DiskApi.cpp src/ui/views/performance/PerformanceDiskView.cpp src/ui/views/performance/PerformanceDiskView.h src/api/linux/gpu/nvml.h src/api/linux/gpu/nvml_hook_funcs.inl src/api/linux/gpu/NvGpuApi.cpp src/api/linux/gpu/NvGpuApi.h src/api/HwMonApi.h src/api/linux/HwMonApi.cpp)
+-target_link_libraries(WSysMon PRIVATE spdlog::spdlog pthread procps ${CMAKE_DL_LIBS} ${GTKMM_LIBRARIES} ${X11_LIBRARIES})
++target_link_libraries(WSysMon PRIVATE spdlog::spdlog pthread ${CMAKE_DL_LIBS} ${GTKMM_LIBRARIES} ${X11_LIBRARIES})
++
++install(
++    TARGETS
++    WSysMon
++    RUNTIME DESTINATION bin
++)
+diff --git a/src/api/process/ProcessManager.h b/src/api/process/ProcessManager.h
+index 44989f4..2e98963 100644
+--- a/src/api/process/ProcessManager.h
++++ b/src/api/process/ProcessManager.h
+@@ -5,8 +5,6 @@
+ #include <map>
+ #include <vector>
+ 
+-#include <proc/readproc.h>
+-
+ #include "ProcessNode.h"
+ #include "../ProcessesApi.h"
+ 
diff --git a/pkgs/by-name/ws/wsysmon/install.patch b/pkgs/by-name/ws/wsysmon/install.patch
deleted file mode 100644
index 4b5946a7ab74..000000000000
--- a/pkgs/by-name/ws/wsysmon/install.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 31e8048..a125b3f 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -20,3 +20,9 @@ include_directories(${GTKMM_INCLUDE_DIRS} ${X11_INCLUDE_DIR})
- 
- add_executable(WSysMon src/main.cpp src/ui/MainWindow.cpp src/ui/widgets/GraphWidget.cpp src/ui/widgets/PerformanceButton.cpp src/ui/views/ProcessesView.cpp src/ui/views/PerformanceView.cpp src/ui/views/performance/PerformanceCPUView.cpp src/ui/views/performance/PerformanceGPUView.cpp src/ui/views/performance/PerformanceNetworkView.cpp src/ui/views/performance/PerformanceRAMView.cpp src/utils/DispatcherThread.cpp src/utils/UnitConverter.cpp src/utils/X11Utils.cpp src/api/process/ProcessManager.cpp src/api/process/ProcessNode.cpp src/api/linux/ProcessesApi.cpp src/api/linux/GPUApi.cpp src/api/linux/NetworkApi.cpp src/api/linux/SystemInfoApi.cpp src/api/DiskApi.h src/api/linux/DiskApi.cpp src/ui/views/performance/PerformanceDiskView.cpp src/ui/views/performance/PerformanceDiskView.h src/api/linux/gpu/nvml.h src/api/linux/gpu/nvml_hook_funcs.inl src/api/linux/gpu/NvGpuApi.cpp src/api/linux/gpu/NvGpuApi.h src/api/HwMonApi.h src/api/linux/HwMonApi.cpp)
- target_link_libraries(WSysMon PRIVATE spdlog::spdlog pthread procps ${CMAKE_DL_LIBS} ${GTKMM_LIBRARIES} ${X11_LIBRARIES})
-+
-+install(
-+    TARGETS
-+    WSysMon
-+    RUNTIME DESTINATION bin
-+)
diff --git a/pkgs/by-name/ws/wsysmon/package.nix b/pkgs/by-name/ws/wsysmon/package.nix
index 0e6635b0292f..76ffb4ab5964 100644
--- a/pkgs/by-name/ws/wsysmon/package.nix
+++ b/pkgs/by-name/ws/wsysmon/package.nix
@@ -1,13 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, substituteAll
-, cmake
-, pkg-config
-, gtkmm3
-, gtk3
-, procps
-, spdlog
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtkmm3,
+  gtk3,
+  spdlog,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,17 +17,15 @@ stdenv.mkDerivation rec {
     owner = "slyfabi";
     repo = "wsysmon";
     rev = version;
-    sha256 = "sha256-5kfZT+hm064qXoAzi0RdmUqXi8VaXamlbm+FJOrGh3A=";
+    hash = "sha256-5kfZT+hm064qXoAzi0RdmUqXi8VaXamlbm+FJOrGh3A=";
   };
 
   patches = [
-    # Prevent CMake from trying to fetch libraries from GitHub
-    (substituteAll {
-      src = ./dependencies.patch;
-      spdlog_src = spdlog.src;
-    })
-    # Add an installPhase
-    ./install.patch
+    # - Dynamically link spdlog
+    # - Remove dependency on procps (had a newer version than this package expected)
+    #   - See https://github.com/SlyFabi/WSysMon/issues/4 for the issue about procps and why it could be removed
+    # - Add an installPhase
+    ./fix-deps-and-add-install.patch
   ];
 
   nativeBuildInputs = [
@@ -39,7 +36,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtkmm3
     gtk3
-    procps
     spdlog
   ];
 
