From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] nixos/services.patroni: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:40 +0000
Message-ID: <335631.patch.92566faf1c5e@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/92566faf1c5eef9fe34e7b8fc0676a04945eb893
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/patroni/default.nix      | 85 +++++++++----------
 1 file changed, 42 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
index 3b563bb89fff..91eb9214a60e 100644
--- a/nixos/modules/services/cluster/patroni/default.nix
+++ b/nixos/modules/services/cluster/patroni/default.nix
@@ -1,5 +1,4 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.patroni;
   defaultUser = "patroni";
@@ -21,20 +20,20 @@ in
 
   options.services.patroni = {
 
-    enable = mkEnableOption "Patroni";
+    enable = lib.mkEnableOption "Patroni";
 
-    postgresqlPackage = mkOption {
-      type = types.package;
-      example = literalExpression "pkgs.postgresql_14";
+    postgresqlPackage = lib.mkOption {
+      type = lib.types.package;
+      example = lib.literalExpression "pkgs.postgresql_14";
       description = ''
         PostgreSQL package to use.
         Plugins can be enabled like this `pkgs.postgresql_14.withPackages (p: [ p.pg_safeupdate p.postgis ])`.
       '';
     };
 
-    postgresqlDataDir = mkOption {
-      type = types.path;
-      defaultText = literalExpression ''"/var/lib/postgresql/''${config.services.patroni.postgresqlPackage.psqlSchema}"'';
+    postgresqlDataDir = lib.mkOption {
+      type = lib.types.path;
+      defaultText = lib.literalExpression ''"/var/lib/postgresql/''${config.services.patroni.postgresqlPackage.psqlSchema}"'';
       example = "/var/lib/postgresql/14";
       default = "/var/lib/postgresql/${cfg.postgresqlPackage.psqlSchema}";
       description = ''
@@ -45,16 +44,16 @@ in
       '';
     };
 
-    postgresqlPort = mkOption {
-      type = types.port;
+    postgresqlPort = lib.mkOption {
+      type = lib.types.port;
       default = 5432;
       description = ''
         The port on which PostgreSQL listens.
       '';
     };
 
-    user = mkOption {
-      type = types.str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = defaultUser;
       example = "postgres";
       description = ''
@@ -63,8 +62,8 @@ in
       '';
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = defaultGroup;
       example = "postgres";
       description = ''
@@ -73,64 +72,64 @@ in
       '';
     };
 
-    dataDir = mkOption {
-      type = types.path;
+    dataDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/patroni";
       description = ''
         Folder where Patroni data will be written, this is where the pgpass password file will be written.
       '';
     };
 
-    scope = mkOption {
-      type = types.str;
+    scope = lib.mkOption {
+      type = lib.types.str;
       example = "cluster1";
       description = ''
         Cluster name.
       '';
     };
 
-    name = mkOption {
-      type = types.str;
+    name = lib.mkOption {
+      type = lib.types.str;
       example = "node1";
       description = ''
         The name of the host. Must be unique for the cluster.
       '';
     };
 
-    namespace = mkOption {
-      type = types.str;
+    namespace = lib.mkOption {
+      type = lib.types.str;
       default = "/service";
       description = ''
         Path within the configuration store where Patroni will keep information about the cluster.
       '';
     };
 
-    nodeIp = mkOption {
-      type = types.str;
+    nodeIp = lib.mkOption {
+      type = lib.types.str;
       example = "192.168.1.1";
       description = ''
         IP address of this node.
       '';
     };
 
-    otherNodesIps = mkOption {
-      type = types.listOf types.str;
+    otherNodesIps = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       example = [ "192.168.1.2" "192.168.1.3" ];
       description = ''
         IP addresses of the other nodes.
       '';
     };
 
-    restApiPort = mkOption {
-      type = types.port;
+    restApiPort = lib.mkOption {
+      type = lib.types.port;
       default = 8008;
       description = ''
         The port on Patroni's REST api listens.
       '';
     };
 
-    softwareWatchdog = mkOption {
-      type = types.bool;
+    softwareWatchdog = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         This will configure Patroni to use the software watchdog built into the Linux kernel
@@ -138,7 +137,7 @@ in
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = format.type;
       default = { };
       description = ''
@@ -148,8 +147,8 @@ in
       '';
     };
 
-    environmentFiles = mkOption {
-      type = with types; attrsOf (nullOr (oneOf [ str path package ]));
+    environmentFiles = lib.mkOption {
+      type = with lib.types; attrsOf (nullOr (oneOf [ str path package ]));
       default = { };
       example = {
         PATRONI_REPLICATION_PASSWORD = "/secret/file";
@@ -159,7 +158,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.patroni.settings = {
       scope = cfg.scope;
@@ -179,7 +178,7 @@ in
         pgpass = "${cfg.dataDir}/pgpass";
       };
 
-      watchdog = mkIf cfg.softwareWatchdog {
+      watchdog = lib.mkIf cfg.softwareWatchdog {
         mode = "required";
         device = "/dev/watchdog";
         safety_margin = 5;
@@ -188,13 +187,13 @@ in
 
 
     users = {
-      users = mkIf (cfg.user == defaultUser) {
+      users = lib.mkIf (cfg.user == defaultUser) {
         patroni = {
           group = cfg.group;
           isSystemUser = true;
         };
       };
-      groups = mkIf (cfg.group == defaultGroup) {
+      groups = lib.mkIf (cfg.group == defaultGroup) {
         patroni = { };
       };
     };
@@ -207,11 +206,11 @@ in
         after = [ "network.target" ];
 
         script = ''
-          ${concatStringsSep "\n" (attrValues (mapAttrs (name: path: ''export ${name}="$(< ${escapeShellArg path})"'') cfg.environmentFiles))}
+          ${lib.concatStringsSep "\n" (lib.attrValues (lib.mapAttrs (name: path: ''export ${name}="$(< ${lib.escapeShellArg path})"'') cfg.environmentFiles))}
           exec ${pkgs.patroni}/bin/patroni ${configFile}
         '';
 
-        serviceConfig = mkMerge [
+        serviceConfig = lib.mkMerge [
           {
             User = cfg.user;
             Group = cfg.group;
@@ -221,7 +220,7 @@ in
             ExecReload = "${pkgs.coreutils}/bin/kill -s HUP $MAINPID";
             KillMode = "process";
           }
-          (mkIf (cfg.postgresqlDataDir == "/var/lib/postgresql/${cfg.postgresqlPackage.psqlSchema}" && cfg.dataDir == "/var/lib/patroni") {
+          (lib.mkIf (cfg.postgresqlDataDir == "/var/lib/postgresql/${cfg.postgresqlPackage.psqlSchema}" && cfg.dataDir == "/var/lib/patroni") {
             StateDirectory = "patroni postgresql postgresql/${cfg.postgresqlPackage.psqlSchema}";
             StateDirectoryMode = "0750";
           })
@@ -229,9 +228,9 @@ in
       };
     };
 
-    boot.kernelModules = mkIf cfg.softwareWatchdog [ "softdog" ];
+    boot.kernelModules = lib.mkIf cfg.softwareWatchdog [ "softdog" ];
 
-    services.udev.extraRules = mkIf cfg.softwareWatchdog ''
+    services.udev.extraRules = lib.mkIf cfg.softwareWatchdog ''
       KERNEL=="watchdog", OWNER="${cfg.user}", GROUP="${cfg.group}", MODE="0600"
     '';
 
@@ -247,5 +246,5 @@ in
     };
   };
 
-  meta.maintainers = [ maintainers.phfroidmont ];
+  meta.maintainers = [ lib.maintainers.phfroidmont ];
 }
