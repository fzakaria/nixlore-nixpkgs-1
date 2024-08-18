From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixos/services.influxdb: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:06 +0000
Message-ID: <335603.patch.0dbb2e5fa1b3@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/0dbb2e5fa1b309148d46edb83d84f3708b3b4642
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix | 37 +++++++++----------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index 6dd4ca3b71cd..9bc0b935d08f 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -1,11 +1,8 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.influxdb;
 
-  configOptions = recursiveUpdate {
+  configOptions = lib.recursiveUpdate {
     meta = {
       bind-address = ":8088";
       commit-timeout = "50ms";
@@ -110,36 +107,36 @@ in
 
     services.influxdb = {
 
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
         description = "Whether to enable the influxdb server";
-        type = types.bool;
+        type = lib.types.bool;
       };
 
-      package = mkPackageOption pkgs "influxdb" { };
+      package = lib.mkPackageOption pkgs "influxdb" { };
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "influxdb";
         description = "User account under which influxdb runs";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         default = "influxdb";
         description = "Group under which influxdb runs";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      dataDir = mkOption {
+      dataDir = lib.mkOption {
         default = "/var/db/influxdb";
         description = "Data directory for influxd data files.";
-        type = types.path;
+        type = lib.types.path;
       };
 
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = {};
         description = "Extra configuration options for influxdb";
-        type = types.attrs;
+        type = lib.types.attrs;
       };
     };
   };
@@ -147,7 +144,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.influxdb.enable {
+  config = lib.mkIf config.services.influxdb.enable {
 
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' 0770 ${cfg.user} ${cfg.group} - -"
@@ -166,16 +163,16 @@ in
       postStart =
         let
           scheme = if configOptions.http.https-enabled then "-k https" else "http";
-          bindAddr = (ba: if hasPrefix ":" ba then "127.0.0.1${ba}" else "${ba}")(toString configOptions.http.bind-address);
+          bindAddr = (ba: if lib.hasPrefix ":" ba then "127.0.0.1${ba}" else "${ba}")(toString configOptions.http.bind-address);
         in
-        mkBefore ''
+        lib.mkBefore ''
           until ${pkgs.curl.bin}/bin/curl -s -o /dev/null ${scheme}://${bindAddr}/ping; do
             sleep 1;
           done
         '';
     };
 
-    users.users = optionalAttrs (cfg.user == "influxdb") {
+    users.users = lib.optionalAttrs (cfg.user == "influxdb") {
       influxdb = {
         uid = config.ids.uids.influxdb;
         group = "influxdb";
@@ -183,7 +180,7 @@ in
       };
     };
 
-    users.groups = optionalAttrs (cfg.group == "influxdb") {
+    users.groups = lib.optionalAttrs (cfg.group == "influxdb") {
       influxdb.gid = config.ids.gids.influxdb;
     };
   };
