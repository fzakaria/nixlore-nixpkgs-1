From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ethercat: package kernel module
Date: Tue, 09 Apr 2024 22:49:00 +0000
Message-ID: <302959.patch.0d357dde6274@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/0d357dde62749df591aa188833b2c1f599e9d2d2
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/kernel.nix  | 199 +++++++++++++++++++++++++++
 pkgs/by-name/et/ethercat/package.nix |  24 +++-
 pkgs/top-level/linux-kernels.nix     |   2 +
 3 files changed, 224 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/et/ethercat/kernel.nix

diff --git a/pkgs/by-name/et/ethercat/kernel.nix b/pkgs/by-name/et/ethercat/kernel.nix
new file mode 100644
index 000000000000..5a4dc072329a
--- /dev/null
+++ b/pkgs/by-name/et/ethercat/kernel.nix
@@ -0,0 +1,199 @@
+{
+  autoreconfHook,
+  pkg-config,
+  stdenv,
+  pkgs,
+  lib,
+  kernel,
+}:
+let
+  deviceKernelCompatabilities = {
+    "6.6" = [ "igc" ];
+    "6.4" = [
+      "e100"
+      "igc"
+    ];
+    "6.1" = [
+      "8139too"
+      "bcmgenet"
+      "e100"
+      # "e1000" # Is broken
+      "e1000e"
+      "igb"
+      # "igc" # Is broken
+      "r8169"
+    ];
+    "5.15" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "igb"
+      "r8169"
+    ];
+    "5.14" = [
+      "8139too"
+      "bcmgenet"
+      "e100"
+      "e1000"
+      "e1000e"
+      "igb"
+      "igc"
+      "r8169"
+    ];
+    "5.10" = [
+      "8139too"
+      "bcmgenet"
+      "e100"
+      "e1000"
+      "e1000e"
+      "igb"
+      "r8169"
+    ];
+    "5.4" = [
+      "e100"
+      "e1000e"
+    ];
+    "4.19" = [ "igb" ];
+    "4.4" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "igb"
+      "r8169"
+    ];
+    "3.18" = [ "igb" ];
+    "3.16" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.14" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.12" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.10" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.8" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.6" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.4" = [
+      "8139too"
+      "e100"
+      "e1000"
+      "e1000e"
+      "r8169"
+    ];
+    "3.2" = [
+      "8139too"
+      "e1000e"
+      "r8169"
+    ];
+    "3.0" = [
+      "8139too"
+      "e100"
+      "e1000"
+    ];
+  };
+
+  kernelVersionMajorMinor = builtins.concatStringsSep "." (
+    lib.lists.take 2 (builtins.splitVersion kernel.version)
+  );
+
+  supportedDrivers = deviceKernelCompatabilities.${kernelVersionMajorMinor};
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  (
+    with pkgs.ethercat;
+    {
+      inherit version;
+      inherit src;
+      inherit meta;
+    }
+    // {
+      pname = "ethercat-kernel";
+
+      separateDebugInfo = true;
+      hardeningDisable = [
+        "pic"
+        "format"
+      ];
+
+      nativeBuildInputs = [
+        autoreconfHook
+        pkg-config
+        kernel.moduleBuildDependencies
+      ];
+
+      enableParallelBuilding = true;
+
+      makeFlags = [
+        "KERNELRELEASE=${kernel.modDirVersion}"
+        "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+        "INSTALL_MOD_PATH=$(out)"
+      ];
+
+      configureFlags = [
+        # Components
+        "--enable-tool=no"
+        "--enable-userlib=no"
+        "--enable-kernel=yes"
+
+        # Features
+        "--enable-eoe=yes"
+        "--enable-cycles=yes"
+        "--enable-rtmutex=yes"
+        "--enable-hrtimer=yes"
+        "--enable-regalias=yes"
+        "--enable-refclkop=yes"
+        "--enable-tty=no" # Is broken
+        "--enable-wildcards"
+
+        # Devices
+        "--enable-generic"
+        "--enable-ccat"
+
+        # Kernel
+        "--with-linux-dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+
+        # Debugging
+        "--enable-debug-if=yes"
+        "--enable-debug-ring=no" # Is broken
+      ] ++ builtins.map (driver: "--enable-${driver}=yes") supportedDrivers;
+
+      buildFlags = [ "modules" ];
+
+      installTargets = [ "modules_install" ];
+    }
+  )
+)
diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 0ecf05010013..ee919ae4d9ec 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   fetchFromGitLab,
   gitUpdater,
+  pkg-config,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
@@ -24,9 +25,30 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  outputs = [
+    "bin"
+    "dev"
+  ];
+
   configureFlags = [
+    # Components
+    "--enable-tool=yes"
     "--enable-userlib=yes"
     "--enable-kernel=no"
+
+    # Features
+    "--enable-eoe=yes"
+    "--enable-cycles=yes"
+    "--enable-rtmutex=yes"
+    "--enable-hrtimer=yes"
+    "--enable-regalias=yes"
+    "--enable-refclkop=yes"
+    "--enable-tty=no" # Is broken in Kernel 6.6
+    "--enable-wildcards"
+
+    # Debugging
+    "--enable-debug-if=yes"
+    "--enable-debug-ring=yes"
   ];
 
   passthru.updateScript = gitUpdater { };
@@ -37,6 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/${finalAttrs.version}/NEWS";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ stv0g ];
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.linux;
   };
 })
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 25459aef3509..3256365288ce 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -357,6 +357,8 @@ in {
 
     dpdk-kmods = callPackage ../os-specific/linux/dpdk-kmods { };
 
+    ethercat = callPackage ../by-name/et/ethercat/kernel.nix {};
+
     exfat-nofuse = if lib.versionOlder kernel.version "5.8" then callPackage ../os-specific/linux/exfat { } else null;
 
     evdi = callPackage ../os-specific/linux/evdi { };
