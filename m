From: "dane" <danerieber@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] universal-pidff: init at 0.0.6
Date: Tue, 13 Aug 2024 17:59:08 +0000
Message-ID: <334445.patch.246c4d4fd95d@nixpkgs.nixlore.dev>
In-Reply-To: <334445@nixpkgs.nixlore.dev>
References: <334445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334445/commits/246c4d4fd95d970d8786ed6c1fc6c1fa0ca23be3
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: DaRacci <me@racci.dev>
---
 .../linux/universal-pidff/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/linux/universal-pidff/default.nix

diff --git a/pkgs/os-specific/linux/universal-pidff/default.nix b/pkgs/os-specific/linux/universal-pidff/default.nix
new file mode 100644
index 000000000000..3325735c279b
--- /dev/null
+++ b/pkgs/os-specific/linux/universal-pidff/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "universal-pidff";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "JacKeTUs";
+    repo = "universal-pidff";
+    rev = "refs/tags/${version}";
+    hash = "sha256-DptLqyjfRCpkbyFAQI8sylyKu2XyZZGrSITva9vcXGQ=";
+  };
+
+  postPatch = ''
+    sed -i 's|depmod|#depmod|' Makefile
+  '';
+
+  hardeningDisable = [
+    "pic"
+    "format"
+  ];
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "KVERSION=${kernel.modDirVersion}"
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+  installTargets = [ "install" ];
+
+  meta = {
+    description = "PIDFF driver with useful patches for initialization of FFB devices";
+    homepage = "https://github.com/JacKeTUs/universal-pidff";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      danerieber
+      racci
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 45f68e06aac0..3e910943790e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -538,6 +538,8 @@ in {
 
     trelay = callPackage ../os-specific/linux/trelay { };
 
+    universal-pidff = callPackage ../os-specific/linux/universal-pidff { };
+
     usbip = callPackage ../os-specific/linux/usbip { };
 
     v86d = callPackage ../os-specific/linux/v86d { };
