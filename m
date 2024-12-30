From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/49] nixos/boot.modprobeConfig: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:23 +0000
Message-ID: <369420.patch.5bb465da0c12@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/5bb465da0c12f3898c3b796ad10da2a037183e58
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/modprobe.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index df0d5d667988..82d1c14536bd 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -4,28 +4,25 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 {
 
   ###### interface
 
   options = {
     boot.modprobeConfig.enable =
-      mkEnableOption "modprobe config. This is useful for systems like containers which do not require a kernel"
+      lib.mkEnableOption "modprobe config. This is useful for systems like containers which do not require a kernel"
       // {
         default = true;
       };
 
     boot.modprobeConfig.useUbuntuModuleBlacklist =
-      mkEnableOption "Ubuntu distro's module blacklist"
+      lib.mkEnableOption "Ubuntu distro's module blacklist"
       // {
         default = true;
       };
 
-    boot.blacklistedKernelModules = mkOption {
-      type = types.listOf types.str;
+    boot.blacklistedKernelModules = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "cirrusfb"
@@ -37,7 +34,7 @@ with lib;
       '';
     };
 
-    boot.extraModprobeConfig = mkOption {
+    boot.extraModprobeConfig = lib.mkOption {
       default = "";
       example = ''
         options parport_pc io=0x378 irq=7 dma=1
@@ -48,23 +45,23 @@ with lib;
         specify module options.  See
         {manpage}`modprobe.d(5)` for details.
       '';
-      type = types.lines;
+      type = lib.types.lines;
     };
 
   };
 
   ###### implementation
 
-  config = mkIf config.boot.modprobeConfig.enable {
+  config = lib.mkIf config.boot.modprobeConfig.enable {
 
     environment.etc."modprobe.d/ubuntu.conf" =
-      mkIf config.boot.modprobeConfig.useUbuntuModuleBlacklist
+      lib.mkIf config.boot.modprobeConfig.useUbuntuModuleBlacklist
         {
           source = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
         };
 
     environment.etc."modprobe.d/nixos.conf".text = ''
-      ${flip concatMapStrings config.boot.blacklistedKernelModules (name: ''
+      ${lib.flip lib.concatMapStrings config.boot.blacklistedKernelModules (name: ''
         blacklist ${name}
       '')}
       ${config.boot.extraModprobeConfig}
@@ -76,7 +73,7 @@ with lib;
 
     environment.systemPackages = [ pkgs.kmod ];
 
-    system.activationScripts.modprobe = stringAfter [ "specialfs" ] ''
+    system.activationScripts.modprobe = lib.stringAfter [ "specialfs" ] ''
       # Allow the kernel to find our wrapped modprobe (which searches
       # in the right location in the Nix store for kernel modules).
       # We need this when the kernel (or some module) auto-loads a
