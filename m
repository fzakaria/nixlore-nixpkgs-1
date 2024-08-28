From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.mqtt2influxdb: remove `with lib;`
Date: Wed, 28 Aug 2024 20:48:31 +0000
Message-ID: <338026.patch.5352447f1ca9@nixpkgs.nixlore.dev>
In-Reply-To: <338026@nixpkgs.nixlore.dev>
References: <338026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338026/commits/5352447f1ca9dd698013309eb31ec72a46c776aa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mqtt2influxdb.nix | 103 +++++++++---------
 1 file changed, 50 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
index d07ce1e66ba3..cefe7acbba2f 100644
--- a/nixos/modules/services/misc/mqtt2influxdb.nix
+++ b/nixos/modules/services/misc/mqtt2influxdb.nix
@@ -4,12 +4,9 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.mqtt2influxdb;
-  filterNull = filterAttrsRecursive (n: v: v != null);
+  filterNull = lib.filterAttrsRecursive (n: v: v != null);
   configFile = (pkgs.formats.yaml {}).generate "mqtt2influxdb.config.yaml" (
     filterNull {
       inherit (cfg) mqtt influxdb;
@@ -17,26 +14,26 @@ let
     }
   );
 
-  pointType = types.submodule {
+  pointType = lib.types.submodule {
     options = {
-      measurement = mkOption {
-        type = types.str;
+      measurement = lib.mkOption {
+        type = lib.types.str;
         description = "Name of the measurement";
       };
-      topic = mkOption {
-        type = types.str;
+      topic = lib.mkOption {
+        type = lib.types.str;
         description = "MQTT topic to subscribe to.";
       };
-      fields = mkOption {
-        type = types.submodule {
+      fields = lib.mkOption {
+        type = lib.types.submodule {
           options = {
-            value = mkOption {
-              type = types.str;
+            value = lib.mkOption {
+              type = lib.types.str;
               default = "$.payload";
               description = "Value to be picked up";
             };
-            type = mkOption {
-              type = with types; nullOr str;
+            type = lib.mkOption {
+              type = with lib.types; nullOr str;
               default = null;
               description = "Type to be picked up";
             };
@@ -44,8 +41,8 @@ let
         };
         description = "Field selector.";
       };
-      tags = mkOption {
-        type = with types; attrsOf str;
+      tags = lib.mkOption {
+        type = with lib.types; attrsOf str;
         default = {};
         description = "Tags applied";
       };
@@ -124,10 +121,10 @@ let
 in {
   options = {
     services.mqtt2influxdb = {
-      enable = mkEnableOption "BigClown MQTT to InfluxDB bridge";
-      package = mkPackageOption pkgs ["python3Packages" "mqtt2influxdb"] {};
-      environmentFiles = mkOption {
-        type = types.listOf types.path;
+      enable = lib.mkEnableOption "BigClown MQTT to InfluxDB bridge";
+      package = lib.mkPackageOption pkgs ["python3Packages" "mqtt2influxdb"] {};
+      environmentFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
         default = [];
         example = [ "/run/keys/mqtt2influxdb.env" ];
         description = ''
@@ -138,23 +135,23 @@ in {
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
           description = "MQTT server port.";
         };
-        username = mkOption {
-          type = with types; nullOr str;
+        username = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "Username used to connect to the MQTT server.";
         };
-        password = mkOption {
-          type = with types; nullOr str;
+        password = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = ''
             MQTT password.
@@ -164,44 +161,44 @@ in {
             the store.
           '';
         };
-        cafile = mkOption {
-          type = with types; nullOr path;
+        cafile = lib.mkOption {
+          type = with lib.types; nullOr path;
           default = null;
           description = "Certification Authority file for MQTT";
         };
-        certfile = mkOption {
-          type = with types; nullOr path;
+        certfile = lib.mkOption {
+          type = with lib.types; nullOr path;
           default = null;
           description = "Certificate file for MQTT";
         };
-        keyfile = mkOption {
-          type = with types; nullOr path;
+        keyfile = lib.mkOption {
+          type = with lib.types; nullOr path;
           default = null;
           description = "Key file for MQTT";
         };
       };
       influxdb = {
-        host = mkOption {
-          type = types.str;
+        host = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1";
           description = "Host where InfluxDB server is running.";
         };
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 8086;
           description = "InfluxDB server port";
         };
-        database = mkOption {
-          type = types.str;
+        database = lib.mkOption {
+          type = lib.types.str;
           description = "Name of the InfluxDB database.";
         };
-        username = mkOption {
-          type = with types; nullOr str;
+        username = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = "Username for InfluxDB login.";
         };
-        password = mkOption {
-          type = with types; nullOr str;
+        password = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = ''
             Password for InfluxDB login.
@@ -211,26 +208,26 @@ in {
             the store.
             '';
         };
-        ssl = mkOption {
-          type = types.bool;
+        ssl = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = "Use SSL to connect to the InfluxDB server.";
         };
-        verify_ssl = mkOption {
-          type = types.bool;
+        verify_ssl = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = "Verify SSL certificate when connecting to the InfluxDB server.";
         };
       };
-      points = mkOption {
-        type = types.listOf pointType;
+      points = lib.mkOption {
+        type = lib.types.listOf pointType;
         default = defaultPoints;
         description = "Points to bridge from MQTT to InfluxDB.";
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.bigclown-mqtt2influxdb = let
       envConfig = cfg.environmentFiles != [];
       finalConfig = if envConfig
@@ -239,7 +236,7 @@ in {
     in {
       description = "BigClown MQTT to InfluxDB bridge";
       wantedBy = ["multi-user.target"];
-      wants = mkIf config.services.mosquitto.enable ["mosquitto.service"];
+      wants = lib.mkIf config.services.mosquitto.enable ["mosquitto.service"];
       preStart = ''
         umask 077
         ${pkgs.envsubst}/bin/envsubst -i "${configFile}" -o "${finalConfig}"
