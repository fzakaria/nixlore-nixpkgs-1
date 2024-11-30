From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.efa: init at 2.13.0
Date: Sat, 30 Nov 2024 11:00:46 +0000
Message-ID: <360375.patch.ddcb770f0635@nixpkgs.nixlore.dev>
In-Reply-To: <360375@nixpkgs.nixlore.dev>
References: <360375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360375/commits/ddcb770f06357a6c2f9ad428a988b910d16f9b16
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 .../linux/efa/cmake-fix-makefile.patch        | 26 +++++++
 pkgs/os-specific/linux/efa/cmake-fixups.patch | 32 +++++++++
 pkgs/os-specific/linux/efa/default.nix        | 72 +++++++++++++++++++
 3 files changed, 130 insertions(+)
 create mode 100644 pkgs/os-specific/linux/efa/cmake-fix-makefile.patch
 create mode 100644 pkgs/os-specific/linux/efa/cmake-fixups.patch
 create mode 100644 pkgs/os-specific/linux/efa/default.nix

diff --git a/pkgs/os-specific/linux/efa/cmake-fix-makefile.patch b/pkgs/os-specific/linux/efa/cmake-fix-makefile.patch
new file mode 100644
index 000000000000..0cb13c84912c
--- /dev/null
+++ b/pkgs/os-specific/linux/efa/cmake-fix-makefile.patch
@@ -0,0 +1,26 @@
+diff --git a/config/Makefile b/config/Makefile
+index e0599f2..bbd3420 100644
+--- a/config/Makefile
++++ b/config/Makefile
+@@ -7,7 +7,7 @@ KBUILD_CPPFLAGS += -Werror -Wno-unused-variable -Wno-uninitialized -Wno-maybe-un
+ obj-m += $(DRIVER_NAME).o
+ $(DRIVER_NAME)-objs := main.o
+
+-KERNEL_DIR ?= /lib/modules/$(shell uname -r)/build
++KERNEL_DIR ?= @KERNEL_DIR@
+
+ modules:
+        $(MAKE) -C $(KERNEL_DIR) M=$(CURDIR) modules
+diff --git a/config/efa.cmake b/config/efa.cmake
+index fc601a2..67e6953 100644
+--- a/config/efa.cmake
++++ b/config/efa.cmake
+@@ -10,7 +10,7 @@ function(set_conf_tmp_dir prologue body)
+   set(tmp_dir "tmp_${rand}")
+   set(tmp_dir ${tmp_dir} PARENT_SCOPE)
+   configure_file(${CMAKE_SOURCE_DIR}/config/main.c.in ${tmp_dir}/main.c @ONLY)
+-  configure_file(${CMAKE_SOURCE_DIR}/config/Makefile ${tmp_dir} COPYONLY)
++  configure_file(${CMAKE_SOURCE_DIR}/config/Makefile ${tmp_dir} @ONLY)
+ endfunction()
+
+ function(try_compile_prog_test)
diff --git a/pkgs/os-specific/linux/efa/cmake-fixups.patch b/pkgs/os-specific/linux/efa/cmake-fixups.patch
new file mode 100644
index 000000000000..06642e31507b
--- /dev/null
+++ b/pkgs/os-specific/linux/efa/cmake-fixups.patch
@@ -0,0 +1,32 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f30f7c4..471d6c8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -6,19 +6,18 @@ project(efa C)
+ 
+ set(KERNEL_VER "" CACHE STRING "Kernel version to build for")
+ if(NOT KERNEL_VER)
+-  execute_process(COMMAND uname -r OUTPUT_VARIABLE uname_r
+-                  OUTPUT_STRIP_TRAILING_WHITESPACE)
+-  set(KERNEL_DIR "/lib/modules/${uname_r}/build")
+-else()
+-  set(KERNEL_DIR "/lib/modules/${KERNEL_VER}/build")
++  message(FATAL_ERROR "Nix build requires KERNEL_VER to be set.")
+ endif()
+ 
+-unset(KERNEL_MAKEFILE CACHE)
+-find_file(KERNEL_MAKEFILE Makefile PATHS ${KERNEL_DIR} NO_DEFAULT_PATH)
++set(KERNEL_DIR "" CACHE STRING "Kernel version to build for")
++if(NOT KERNEL_DIR)
++  message(FATAL_ERROR "Nix build requires KERNEL_DIR to be set.")
++endif()
++
++set(KERNEL_MAKEFILE "" CACHE STRING "Kernel Makefile to use")
+ if(NOT KERNEL_MAKEFILE)
+-  message(FATAL_ERROR "No kernel Makefile")
++  message(FATAL_ERROR "Nix build requires KERNEL_MAKEFILE to be set.")
+ endif()
+-message("-- Kernel directory - ${KERNEL_DIR}")
+ 
+ set(GCOV_PROFILE OFF CACHE BOOL "Enable GCOV profiling")
+ set(ENABLE_P2P ON CACHE BOOL "Enable Peer-to-peer memory")
diff --git a/pkgs/os-specific/linux/efa/default.nix b/pkgs/os-specific/linux/efa/default.nix
new file mode 100644
index 000000000000..696b4e32705f
--- /dev/null
+++ b/pkgs/os-specific/linux/efa/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  coreutils,
+  fetchFromGitHub,
+  gitUpdater,
+  kernel,
+}:
+let
+  rev-prefix = "efa_linux_";
+  version = "2.13.0";
+  src = fetchFromGitHub {
+    owner = "amzn";
+    repo = "amzn-drivers";
+    rev = "${rev-prefix}${version}";
+    hash = "sha256-Nt/MU25E0jZ7d7xhLE0fqY699hap64XFWnj3jB8cY44=";
+  };
+
+  sourceRoot = "${src}/kernel/linux/efa/";
+in
+stdenv.mkDerivation {
+  inherit version;
+  src = sourceRoot;
+  name = "efa-${version}-${kernel.version}";
+
+  patches = [
+    ./cmake-fixups.patch
+    ./cmake-fix-makefile.patch
+  ];
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    cmake
+    coreutils
+  ];
+  makeFlags = kernel.makeFlags;
+  cmakeFlags = [
+    "-DKERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "-DKERNEL_MAKEFILE=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/Makefile"
+    "-DKERNEL_VER=${kernel.modDirVersion}"
+  ];
+  postPatch = ''
+    patchShebangs --build config/
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    echo $(pwd)
+    $STRIP -S src/efa.ko
+    dest=$out/lib/modules/${kernel.modDirVersion}/misc
+    mkdir -p $dest
+    cp src/efa.ko $dest/
+    xz $dest/efa.ko
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    inherit rev-prefix;
+  };
+
+  meta = with lib; {
+    description = "Amazon Elastic Fabric Adapter (EFA) driver for Linux";
+    homepage = "https://github.com/amzn/amzn-drivers";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [
+      sielicki
+    ];
+    platforms = platforms.linux;
+  };
+}
