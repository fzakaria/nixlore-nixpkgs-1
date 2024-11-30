From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.nvidia_x11: add efa-nv-peermem
Date: Sat, 30 Nov 2024 11:00:48 +0000
Message-ID: <360375.patch.56f96df23af3@nixpkgs.nixlore.dev>
In-Reply-To: <360375@nixpkgs.nixlore.dev>
References: <360375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360375/commits/56f96df23af31a09d02c3d67f7618837d379d52c
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 .../linux/efa/nv-peermem-cmakefixups.patch    | 49 ++++++++++++++
 pkgs/os-specific/linux/efa/nv-peermem.nix     | 66 +++++++++++++++++++
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  7 ++
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/os-specific/linux/efa/nv-peermem-cmakefixups.patch
 create mode 100644 pkgs/os-specific/linux/efa/nv-peermem.nix

diff --git a/pkgs/os-specific/linux/efa/nv-peermem-cmakefixups.patch b/pkgs/os-specific/linux/efa/nv-peermem-cmakefixups.patch
new file mode 100644
index 000000000000..4b372feffce8
--- /dev/null
+++ b/pkgs/os-specific/linux/efa/nv-peermem-cmakefixups.patch
@@ -0,0 +1,49 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e5892d4..604534e 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -4,31 +4,28 @@
+ cmake_minimum_required(VERSION 2.8.11)
+ project(efa_nv_peermem C)
+ 
+-set(KERNEL_VER "" CACHE STRING "Kernel version to build for")
+ if(NOT KERNEL_VER)
+-  execute_process(COMMAND uname -r OUTPUT_VARIABLE uname_r
+-                  OUTPUT_STRIP_TRAILING_WHITESPACE)
+-  set(KERNEL_DIR "/lib/modules/${uname_r}/build")
+-else()
+-  set(KERNEL_DIR "/lib/modules/${KERNEL_VER}/build")
++  message(FATAL_ERROR "No kernel version argument")
++endif()
++if(NOT KERNEL_DIR)
++  message(FATAL_ERROR "No kernel dir argument")
++endif()
++if(NOT NVIDIA_DIR)
++  message(FATAL_ERROR "No nvidia kernel dir argument")
+ endif()
+ 
+-unset(KERNEL_MAKEFILE CACHE)
+ find_file(KERNEL_MAKEFILE Makefile PATHS ${KERNEL_DIR} NO_DEFAULT_PATH)
+ if(NOT KERNEL_MAKEFILE)
+   message(FATAL_ERROR "No kernel Makefile")
+ endif()
+ message("-- Kernel directory - ${KERNEL_DIR}")
+ 
+-set(NVIDIA_DIR "" CACHE PATH "Path to NVIDIA directory")
+-if(NVIDIA_DIR)
+-  unset(NVIDIA_MODULE_SYMVERS CACHE)
+-  find_file(NVIDIA_MODULE_SYMVERS Module.symvers PATHS ${NVIDIA_DIR} REQUIRED NO_DEFAULT_PATH)
+-  if(NOT NVIDIA_MODULE_SYMVERS)
+-    message(FATAL_ERROR "No NVIDIA Module.symvers")
+-  else()
+-    message("-- NVIDIA directory - ${NVIDIA_DIR}")
+-  endif()
++unset(NVIDIA_MODULE_SYMVERS CACHE)
++find_file(NVIDIA_MODULE_SYMVERS Module.symvers PATHS ${NVIDIA_DIR} REQUIRED NO_DEFAULT_PATH)
++if(NOT NVIDIA_MODULE_SYMVERS)
++  message(FATAL_ERROR "No NVIDIA Module.symvers")
++else()
++  message("-- NVIDIA directory - ${NVIDIA_DIR}")
+ endif()
+ 
+ set(GCOV_PROFILE OFF CACHE BOOL "Enable GCOV profiling")
diff --git a/pkgs/os-specific/linux/efa/nv-peermem.nix b/pkgs/os-specific/linux/efa/nv-peermem.nix
new file mode 100644
index 000000000000..d9e9f57ce442
--- /dev/null
+++ b/pkgs/os-specific/linux/efa/nv-peermem.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  coreutils,
+  fetchFromGitHub,
+  gitUpdater,
+  kernel,
+  nvidia-open,
+  broken,
+}:
+let
+  rev-prefix = "efa_nv_peermem_linux_";
+  version = "1.1.1";
+  src = fetchFromGitHub {
+    owner = "amzn";
+    repo = "amzn-drivers";
+    rev = "${rev-prefix}${version}";
+    hash = "sha256-Lfww9dyMu/1gjW+9Pf8rvdE1+tXQaAjBci3AUdTKcqU=";
+  };
+
+  sourceRoot = "${src}/kernel/linux/efa_nv_peermem/";
+in
+stdenv.mkDerivation {
+  inherit version;
+  src = sourceRoot;
+  name = "efa-nv-peermem-${version}-${kernel.version}";
+
+  patches = [ ./nv-peermem-cmakefixups.patch ];
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ cmake ];
+  makeFlags = kernel.makeFlags;
+  cmakeFlags = [
+    "-DKERNEL_VER=${kernel.modDirVersion}"
+    "-DKERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "-DNVIDIA_DIR=${nvidia-open.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    echo $(pwd)
+    $STRIP -S src/efa_nv_peermem.ko
+    dest=$out/lib/modules/${kernel.modDirVersion}/misc
+    mkdir -p $dest
+    cp src/efa_nv_peermem.ko $dest/
+    xz $dest/efa_nv_peermem.ko
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    inherit rev-prefix;
+  };
+
+  meta = with lib; {
+    description = "Amazon Elastic Fabric Adapter (EFA) NVIDIA GPUDirect driver for Linux";
+    homepage = "https://github.com/amzn/amzn-drivers";
+    license = licenses.gpl2Only;
+    inherit broken;
+    maintainers = with maintainers; [
+      sielicki
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index b74af83021d9..fbd76134cd56 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -28,6 +28,7 @@
 , postInstall ? null
 , broken ? false
 , brokenOpen ? broken
+, brokenEFANVPeerMem ? (broken || brokenOpen)
 }@args:
 
 { lib
@@ -246,6 +247,12 @@ let
             broken = brokenOpen;
           })
           openSha256;
+        efa-nv-peermem = lib.mapNullable
+          (nvidia-open: callPackage ../efa/nv-peermem.nix {
+            inherit nvidia-open;
+            broken = brokenEFANVPeerMem;
+          })
+          self.open;
         settings =
           if useSettings then
             (if settings32Bit then pkgsi686Linux.callPackage else callPackage) (import ./settings.nix self settingsSha256)
