From: "Sergei Lukianov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asus-wmi-sensors: drop
Date: Wed, 07 May 2025 23:03:25 +0000
Message-ID: <405088.patch.d7626b2f9579@nixpkgs.nixlore.dev>
In-Reply-To: <405088@nixpkgs.nixlore.dev>
References: <405088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405088/commits/d7626b2f9579680ff6c75cf0a3f5e5bfc2c8169c
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This driver has been integrated into the kernel mainline as of version
5.17: https://github.com/electrified/asus-wmi-sensors

ZHF: https://hydra.nixos.org/build/296172908

Signed-off-by: Sergei Lukianov <me@slukjanov.name>
---
 .../linux/asus-wmi-sensors/default.nix        | 45 -------------------
 pkgs/top-level/linux-kernels.nix              |  2 -
 2 files changed, 47 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/asus-wmi-sensors/default.nix

diff --git a/pkgs/os-specific/linux/asus-wmi-sensors/default.nix b/pkgs/os-specific/linux/asus-wmi-sensors/default.nix
deleted file mode 100644
index c73086722de5..000000000000
--- a/pkgs/os-specific/linux/asus-wmi-sensors/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  kernel,
-}:
-
-stdenv.mkDerivation rec {
-  name = "asus-wmi-sensors-${version}-${kernel.version}";
-  version = "unstable-2019-11-07";
-
-  # The original was deleted from github, but this seems to be an active fork
-  src = fetchFromGitHub {
-    owner = "electrified";
-    repo = "asus-wmi-sensors";
-    rev = "8daafd45d1b860cf5b17eee1c94d93feb04164a9";
-    sha256 = "0kc0xlrsmf783ln5bqyj6qxzmrhdxdfdd2b9ygf2lbl2153i04vc";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  preConfigure = ''
-    sed -i 's|depmod|#depmod|' Makefile
-  '';
-
-  makeFlags = [
-    "TARGET=${kernel.modDirVersion}"
-    "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
-    "MODDESTDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
-  ];
-
-  meta = with lib; {
-    description = "Linux HWMON (lmsensors) sensors driver for various ASUS Ryzen and Threadripper motherboards";
-    homepage = "https://github.com/electrified/asus-wmi-sensors";
-    license = licenses.gpl2Only;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = with maintainers; [ Frostman ];
-    broken = versionOlder kernel.version "4.12";
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 900ef2f76a26..cc788db89b96 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -461,8 +461,6 @@ in
 
         asus-ec-sensors = callPackage ../os-specific/linux/asus-ec-sensors { };
 
-        asus-wmi-sensors = callPackage ../os-specific/linux/asus-wmi-sensors { };
-
         ena = callPackage ../os-specific/linux/ena { };
 
         lenovo-legion-module = callPackage ../os-specific/linux/lenovo-legion { };
