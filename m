From: "Harold" <qhua948@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modprobe: Added `boot.modprobeConfig.useUbuntuModuleBlacklist`.
Date: Wed, 21 Feb 2024 01:30:53 +0000
Message-ID: <290330.patch.4f1dc4bfb7b5@nixpkgs.nixlore.dev>
In-Reply-To: <290330@nixpkgs.nixlore.dev>
References: <290330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290330/commits/4f1dc4bfb7b5c7a6d5e77d331bc1a349e76d5808
X-GitHub-Login: qhua948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allowing disable of the Ubuntu blacklist.
---
 nixos/modules/system/boot/modprobe.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index d751c4462d3f..5738c39d15ff 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -11,6 +11,10 @@ with lib;
       default = true;
     };
 
+    boot.modprobeConfig.useUbuntuModuleBlacklist = mkEnableOption (lib.mdDoc "Ubuntu distro's module blacklist") // {
+      default = true;
+    };
+
     boot.blacklistedKernelModules = mkOption {
       type = types.listOf types.str;
       default = [];
@@ -43,7 +47,9 @@ with lib;
 
   config = mkIf config.boot.modprobeConfig.enable {
 
-    environment.etc."modprobe.d/ubuntu.conf".source = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
+    environment.etc."modprobe.d/ubuntu.conf" = mkIf config.boot.modprobeConfig.useUbuntuModuleBlacklist {
+      source = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
+    };
 
     environment.etc."modprobe.d/nixos.conf".text =
       ''
