From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/44] nixos/hardware.sane.brscan5: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:34 +0000
Message-ID: <335647.patch.bbea258a9dc6@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/bbea258a9dc6ccf7e776f3523337796ae037631b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardware/sane_extra_backends/brscan5.nix  | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
index 5236970337d8..38330eb69215 100644
--- a/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
+++ b/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
@@ -1,11 +1,8 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.hardware.sane.brscan5;
 
-  netDeviceList = attrValues cfg.netDevices;
+  netDeviceList = lib.attrValues cfg.netDevices;
 
   etcFiles = pkgs.callPackage ./brscan5_etc_files.nix { netDevices = netDeviceList; };
 
@@ -13,8 +10,8 @@ let
 
     options = {
 
-      name = mkOption {
-        type = types.str;
+      name = lib.mkOption {
+        type = lib.types.str;
         description = ''
           The friendly name you give to the network device. If undefined,
           the name of attribute will be used.
@@ -23,8 +20,8 @@ let
         example = "office1";
       };
 
-      model = mkOption {
-        type = types.str;
+      model = lib.mkOption {
+        type = lib.types.str;
         description = ''
           The model of the network device.
         '';
@@ -32,8 +29,8 @@ let
         example = "ADS-1200";
       };
 
-      ip = mkOption {
-        type = with types; nullOr str;
+      ip = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         description = ''
           The ip address of the device. If undefined, you will have to
@@ -43,8 +40,8 @@ let
         example = "192.168.1.2";
       };
 
-      nodename = mkOption {
-        type = with types; nullOr str;
+      nodename = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         description = ''
           The node name of the device. If undefined, you will have to
@@ -58,7 +55,7 @@ let
 
 
     config =
-      { name = mkDefault name;
+      { name = lib.mkDefault name;
       };
   };
 
@@ -68,15 +65,15 @@ in
   options = {
 
     hardware.sane.brscan5.enable =
-      mkEnableOption "the Brother brscan5 sane backend";
+      lib.mkEnableOption "the Brother brscan5 sane backend";
 
-    hardware.sane.brscan5.netDevices = mkOption {
+    hardware.sane.brscan5.netDevices = lib.mkOption {
       default = {};
       example =
         { office1 = { model = "MFC-7860DW"; ip = "192.168.1.2"; };
           office2 = { model = "MFC-7860DW"; nodename = "BRW0080927AFBCE"; };
         };
-      type = with types; attrsOf (submodule netDeviceOpts);
+      type = with lib.types; attrsOf (submodule netDeviceOpts);
       description = ''
         The list of network devices that will be registered against the brscan5
         sane backend.
@@ -84,7 +81,7 @@ in
     };
   };
 
-  config = mkIf (config.hardware.sane.enable && cfg.enable) {
+  config = lib.mkIf (config.hardware.sane.enable && cfg.enable) {
 
     hardware.sane.extraBackends = [
       pkgs.brscan5
@@ -97,7 +94,7 @@ in
     environment.etc."sane.d/dll.d/brother5.conf".source = "${pkgs.brscan5}/etc/sane.d/dll.d/brother5.conf";
 
     assertions = [
-      { assertion = all (x: !(null != x.ip && null != x.nodename)) netDeviceList;
+      { assertion = lib.all (x: !(null != x.ip && null != x.nodename)) netDeviceList;
         message = ''
           When describing a network device as part of the attribute list
           `hardware.sane.brscan5.netDevices`, only one of its `ip` or `nodename`
