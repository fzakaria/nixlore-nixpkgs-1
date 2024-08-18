From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] nixos/services.bcg: remove `with lib;`
Date: Sun, 18 Aug 2024 14:19:28 +0000
Message-ID: <335618.patch.11c69dd99f63@nixpkgs.nixlore.dev>
In-Reply-To: <335618@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618/commits/11c69dd99f6350b9cd67b193ee0b5a15b3de7439
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bcg.nix | 89 ++++++++++++++---------------
 1 file changed, 43 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/services/misc/bcg.nix b/nixos/modules/services/misc/bcg.nix
index 63c441833d95..98193fcafb3e 100644
--- a/nixos/modules/services/misc/bcg.nix
+++ b/nixos/modules/services/misc/bcg.nix
@@ -4,13 +4,10 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.bcg;
   configFile = (pkgs.formats.yaml {}).generate "bcg.conf.yaml" (
-    filterAttrsRecursive (n: v: v != null) {
+    lib.filterAttrsRecursive (n: v: v != null) {
       inherit (cfg) device name mqtt;
       retain_node_messages = cfg.retainNodeMessages;
       qos_node_messages = cfg.qosNodeMessages;
@@ -25,10 +22,10 @@ in
 {
   options = {
     services.bcg = {
-      enable = mkEnableOption "BigClown gateway";
-      package = mkPackageOption pkgs [ "python3Packages" "bcg" ] { };
-      environmentFiles = mkOption {
-        type = types.listOf types.path;
+      enable = lib.mkEnableOption "BigClown gateway";
+      package = lib.mkPackageOption pkgs [ "python3Packages" "bcg" ] { };
+      environmentFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
         default = [];
         example = [ "/run/keys/bcg.env" ];
         description = ''
@@ -38,17 +35,17 @@ in
           This is useful to avoid putting secrets into the nix store.
         '';
       };
-      verbose = mkOption {
-        type = types.enum ["CRITICAL" "ERROR" "WARNING" "INFO" "DEBUG"];
+      verbose = lib.mkOption {
+        type = lib.types.enum ["CRITICAL" "ERROR" "WARNING" "INFO" "DEBUG"];
         default = "WARNING";
         description = "Verbosity level.";
       };
-      device = mkOption {
-        type = types.str;
+      device = lib.mkOption {
+        type = lib.types.str;
         description = "Device name to configure gateway to use.";
       };
-      name = mkOption {
-        type = with types; nullOr str;
+      name = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         description = ''
           Name for the device.
@@ -61,86 +58,86 @@ in
         '';
       };
       mqtt = {
-        host = mkOption {
-          type = types.str;
+        host = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1";
           description = "Host where MQTT server is running.";
         };
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 1883;
           description = "Port of MQTT server.";
         };
-        username = mkOption {
-          type = with types; nullOr str;
+        username = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "MQTT server access username.";
         };
-        password = mkOption {
-          type = with types; nullOr str;
+        password = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "MQTT server access password.";
         };
-        cafile = mkOption {
-          type = with types; nullOr str;
+        cafile = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "Certificate Authority file for MQTT server access.";
         };
-        certfile = mkOption {
-          type = with types; nullOr str;
+        certfile = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "Certificate file for MQTT server access.";
         };
-        keyfile = mkOption {
-          type = with types; nullOr str;
+        keyfile = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "Key file for MQTT server access.";
         };
       };
-      retainNodeMessages = mkOption {
-        type = types.bool;
+      retainNodeMessages = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Specify that node messages should be retaied in MQTT broker.";
       };
-      qosNodeMessages = mkOption {
-        type = types.int;
+      qosNodeMessages = lib.mkOption {
+        type = lib.types.int;
         default = 1;
         description = "Set the guarantee of MQTT message delivery.";
       };
-      baseTopicPrefix = mkOption {
-        type = types.str;
+      baseTopicPrefix = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = "Topic prefix added to all MQTT messages.";
       };
-      automaticRemoveKitFromNames = mkOption {
-        type = types.bool;
+      automaticRemoveKitFromNames = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Automatically remove kits.";
       };
-      automaticRenameKitNodes = mkOption {
-        type = types.bool;
+      automaticRenameKitNodes = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Automatically rename kit's nodes.";
       };
-      automaticRenameGenericNodes = mkOption {
-        type = types.bool;
+      automaticRenameGenericNodes = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Automatically rename generic nodes.";
       };
-      automaticRenameNodes = mkOption {
-        type = types.bool;
+      automaticRenameNodes = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Automatically rename all nodes.";
       };
-      rename = mkOption {
-        type = with types; attrsOf str;
+      rename = lib.mkOption {
+        type = with lib.types; attrsOf str;
         default = {};
         description = "Rename nodes to different name.";
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = with pkgs; [
       python3Packages.bcg
       python3Packages.bch
@@ -156,7 +153,7 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ] ++ lib.optional config.services.mosquitto.enable "mosquitto.service";
       after = [ "network-online.target" ];
-      preStart = mkIf envConfig ''
+      preStart = lib.mkIf envConfig ''
         umask 077
         ${pkgs.envsubst}/bin/envsubst -i "${configFile}" -o "${finalConfig}"
         '';
