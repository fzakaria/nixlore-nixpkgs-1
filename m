From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/handheld-daemon: add adjustor options
Date: Tue, 08 Oct 2024 12:28:31 +0000
Message-ID: <347279.patch.9d330719900d@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279/commits/9d330719900d0e88261b4a93829088d5c003d5f5
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/handheld-daemon.nix     | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
index c1a628e1697d..c7358968b7ea 100644
--- a/nixos/modules/services/hardware/handheld-daemon.nix
+++ b/nixos/modules/services/hardware/handheld-daemon.nix
@@ -16,6 +16,11 @@ in
       package = mkPackageOption pkgs "handheld-daemon-ui" { };
     };
 
+    adjustor = {
+      enable = mkEnableOption "Handheld Daemon TDP control plugin";
+      package = mkPackageOption pkgs "adjustor" { };
+    };
+
     user = mkOption {
       type = types.str;
       description = ''
@@ -24,13 +29,22 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = let
+    hhdPackage = cfg.package.override {
+      withAdjustor = cfg.adjustor.enable;
+      adjustor = cfg.adjustor.package;
+    };
+  in mkIf cfg.enable {
     services.handheld-daemon.ui.enable = mkDefault true;
     environment.systemPackages = [
-      cfg.package
+      hhdPackage
     ] ++ lib.optional cfg.ui.enable cfg.ui.package;
-    services.udev.packages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
+    services.udev.packages = [ hhdPackage ];
+    systemd.packages = [ hhdPackage ];
+
+    boot.extraModulePackages = mkIf cfg.adjustor.enable [
+      config.boot.kernelPackages.acpi_call
+    ];
 
     systemd.services.handheld-daemon = {
       description = "Handheld Daemon";
@@ -45,7 +59,7 @@ in
       ];
 
       serviceConfig = {
-        ExecStart = "${ lib.getExe cfg.package } --user ${ cfg.user }";
+        ExecStart = "${ lib.getExe hhdPackage } --user ${ cfg.user }";
         Nice = "-12";
         Restart = "on-failure";
         RestartSec = "10";
