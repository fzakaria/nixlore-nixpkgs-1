From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixos/services.pgmanage: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:09 +0000
Message-ID: <335603.patch.18c0ca571450@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/18c0ca571450f006fdf3a8d20b485872705a27b4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/pgmanage.nix | 67 +++++++++----------
 1 file changed, 32 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/databases/pgmanage.nix b/nixos/modules/services/databases/pgmanage.nix
index c405162ed87e..fe3d1b5bfb9d 100644
--- a/nixos/modules/services/databases/pgmanage.nix
+++ b/nixos/modules/services/databases/pgmanage.nix
@@ -1,7 +1,4 @@
 { lib, pkgs, config, ... } :
-
-with lib;
-
 let
   cfg = config.services.pgmanage;
 
@@ -16,7 +13,7 @@ let
 
       super_only = ${builtins.toJSON cfg.superOnly}
 
-      ${optionalString (cfg.loginGroup != null) "login_group = ${cfg.loginGroup}"}
+      ${lib.optionalString (cfg.loginGroup != null) "login_group = ${cfg.loginGroup}"}
 
       login_timeout = ${toString cfg.loginTimeout}
 
@@ -24,7 +21,7 @@ let
 
       sql_root = ${cfg.sqlRoot}
 
-      ${optionalString (cfg.tls != null) ''
+      ${lib.optionalString (cfg.tls != null) ''
       tls_cert = ${cfg.tls.cert}
       tls_key = ${cfg.tls.key}
       ''}
@@ -35,8 +32,8 @@ let
 
   pgmanageConnectionsFile = pkgs.writeTextFile {
     name = "pgmanage-connections.conf";
-    text = concatStringsSep "\n"
-      (mapAttrsToList (name : conn : "${name}: ${conn}") cfg.connections);
+    text = lib.concatStringsSep "\n"
+      (lib.mapAttrsToList (name : conn : "${name}: ${conn}") cfg.connections);
   };
 
   pgmanage = "pgmanage";
@@ -44,12 +41,12 @@ let
 in {
 
   options.services.pgmanage = {
-    enable = mkEnableOption "PostgreSQL Administration for the web";
+    enable = lib.mkEnableOption "PostgreSQL Administration for the web";
 
-    package = mkPackageOption pkgs "pgmanage" { };
+    package = lib.mkPackageOption pkgs "pgmanage" { };
 
-    connections = mkOption {
-      type = types.attrsOf types.str;
+    connections = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
       default = {};
       example = {
         nuc-server  = "hostaddr=192.168.0.100 port=5432 dbname=postgres";
@@ -68,8 +65,8 @@ in {
       '';
     };
 
-    allowCustomConnections = mkOption {
-      type = types.bool;
+    allowCustomConnections = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         This tells pgmanage whether or not to allow anyone to use a custom
@@ -77,16 +74,16 @@ in {
       '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 8080;
       description = ''
         This tells pgmanage what port to listen on for browser requests.
       '';
     };
 
-    localOnly = mkOption {
-      type = types.bool;
+    localOnly = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         This tells pgmanage whether or not to set the listening socket to local
@@ -94,8 +91,8 @@ in {
       '';
     };
 
-    superOnly = mkOption {
-      type = types.bool;
+    superOnly = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         This tells pgmanage whether or not to only allow super users to
@@ -106,8 +103,8 @@ in {
       '';
     };
 
-    loginGroup = mkOption {
-      type = types.nullOr types.str;
+    loginGroup = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         This tells pgmanage to only allow users in a certain PostgreSQL group to
@@ -116,8 +113,8 @@ in {
       '';
     };
 
-    loginTimeout = mkOption {
-      type = types.int;
+    loginTimeout = lib.mkOption {
+      type = lib.types.int;
       default = 3600;
       description = ''
         Number of seconds of inactivity before user is automatically logged
@@ -125,8 +122,8 @@ in {
       '';
     };
 
-    sqlRoot = mkOption {
-      type = types.str;
+    sqlRoot = lib.mkOption {
+      type = lib.types.str;
       default = "/var/lib/pgmanage";
       description = ''
         This tells pgmanage where to put the SQL file history. All tabs are saved
@@ -135,15 +132,15 @@ in {
       '';
     };
 
-    tls = mkOption {
-      type = types.nullOr (types.submodule {
+    tls = lib.mkOption {
+      type = lib.types.nullOr (lib.types.submodule {
         options = {
-          cert = mkOption {
-            type = types.str;
+          cert = lib.mkOption {
+            type = lib.types.str;
             description = "TLS certificate";
           };
-          key = mkOption {
-            type = types.str;
+          key = lib.mkOption {
+            type = lib.types.str;
             description = "TLS key";
           };
         };
@@ -162,8 +159,8 @@ in {
       '';
     };
 
-    logLevel = mkOption {
-      type = types.enum ["error" "warn" "notice" "info"];
+    logLevel = lib.mkOption {
+      type = lib.types.enum ["error" "warn" "notice" "info"];
       default = "error";
       description = ''
         Verbosity of logs
@@ -171,7 +168,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.pgmanage = {
       description = "pgmanage - PostgreSQL Administration for the web";
       wants    = [ "postgresql.service" ];
@@ -181,7 +178,7 @@ in {
         User         = pgmanage;
         Group        = pgmanage;
         ExecStart    = "${cfg.package}/sbin/pgmanage -c ${confFile}" +
-                       optionalString cfg.localOnly " --local-only=true";
+                       lib.optionalString cfg.localOnly " --local-only=true";
       };
     };
     users = {
