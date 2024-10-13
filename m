From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Readability updates and using abstractions
Date: Sun, 13 Oct 2024 16:17:03 +0000
Message-ID: <348301.patch.011273818bf7@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/011273818bf7873d34fa049f386cb4cb56754e69
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 39 ++++++++++------------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 9abede2c737b..75a61803f5a5 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -4,17 +4,16 @@
   config,
   ...
 }:
-with lib;
 let
   cfg = config.services.usbipd;
-  device = types.submodule {
+  device = lib.types.submodule {
     options = {
-      productid = mkOption {
-        type = types.str;
+      productid = lib.mkOption {
+        type = lib.types.str;
         description = "The product id of the device";
       };
-      vendorid = mkOption {
-        type = types.str;
+      vendorid = lib.mkOption {
+        type = lib.types.str;
         description = "The vendor id of the device";
       };
     };
@@ -22,14 +21,10 @@ let
 in
 {
   options.services.usbipd = {
-    enable = mkEnableOption "usbip server";
-    kernelPackage = mkOption {
-      type = types.package;
-      default = pkgs.linuxPackages_latest.usbip;
-      description = "The kernel module package to install.";
-    };
-    devices = mkOption {
-      type = types.listOf device;
+    enable = lib.mkEnableOption "usbip server";
+    kernelPackage = lib.mkPackageOption pkgs.linuxPackages_latest "usbip" {};
+    devices = lib.mkOption {
+      type = lib.types.listOf device;
       default = [ ];
       description = "List of USB devices to watch and automatically export.";
       example = [
@@ -39,22 +34,22 @@ in
         }
       ];
     };
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = "Open port 3240 for usbipd";
       example = false;
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     boot.extraModulePackages = [ cfg.kernelPackage ];
     boot.kernelModules = [
       "usbip-core"
       "usbip-host"
     ];
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 3240 ];
-    services.udev.extraRules = strings.concatLines (
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 3240 ];
+    services.udev.extraRules = lib.strings.concatLines (
       (map (
         dev:
         "ACTION==\"add\", SUBSYSTEM==\"usb\", ATTRS{idProduct}==\"${dev.productid}\", ATTRS{idVendor}==\"${dev.vendorid}\", RUN+=\"${pkgs.systemd}/bin/systemctl restart usbip-${dev.vendorid}:${dev.productid}.service\""
@@ -92,13 +87,13 @@ in
         usbipd = {
           wantedBy = [ "multi-user.target" ];
           script = ''
-            ${pkgs.kmod}/bin/modprobe usbip-host usbip-core
-            exec ${cfg.kernelPackage}/bin/usbipd -D
+            ${lib.getExe' pkgs.kmod "modprobe"} usbip-host usbip-core
+            exec ${lib.getExe' cfg.kernelPackage "usbipd"} -D
           '';
           serviceConfig.Type = "forking";
         };
       };
   };
-  meta.maintainers = with maintainers; [ cbingman ];
+  meta.maintainers = with lib.maintainers; [ cbingman ];
   meta.buildDocsInSandbox = false;
 }
