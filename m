From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] nixos/services.hbase-standalone: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:05 +0000
Message-ID: <335603.patch.3db1445493cb@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/3db1445493cb3a3f31b0af3ca5b1e103d46fd442
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/databases/hbase-standalone.nix   | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/databases/hbase-standalone.nix b/nixos/modules/services/databases/hbase-standalone.nix
index ac37e3932932..d3d2999eaeed 100644
--- a/nixos/modules/services/databases/hbase-standalone.nix
+++ b/nixos/modules/services/databases/hbase-standalone.nix
@@ -1,7 +1,4 @@
 { config, options, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.hbase-standalone;
   opt = options.services.hbase-standalone;
@@ -33,7 +30,7 @@ let
 in {
 
   imports = [
-    (mkRenamedOptionModule [ "services" "hbase" ] [ "services" "hbase-standalone" ])
+    (lib.mkRenamedOptionModule [ "services" "hbase" ] [ "services" "hbase-standalone" ])
   ];
 
   ###### interface
@@ -41,31 +38,31 @@ in {
   options = {
     services.hbase-standalone = {
 
-      enable = mkEnableOption ''
+      enable = lib.mkEnableOption ''
         HBase master in standalone mode with embedded regionserver and zookeper.
         Do not use this configuration for production nor for evaluating HBase performance
       '';
 
-      package = mkPackageOption pkgs "hbase" { };
+      package = lib.mkPackageOption pkgs "hbase" { };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "hbase";
         description = ''
           User account under which HBase runs.
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "hbase";
         description = ''
           Group account under which HBase runs.
         '';
       };
 
-      dataDir = mkOption {
-        type = types.path;
+      dataDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/hbase";
         description = ''
           Specifies location of HBase database files. This location should be
@@ -74,21 +71,21 @@ in {
         '';
       };
 
-      logDir = mkOption {
-        type = types.path;
+      logDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/log/hbase";
         description = ''
           Specifies the location of HBase log files.
         '';
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = with lib.types; attrsOf (oneOf [ str int bool ]);
         default = {
           "hbase.rootdir" = "file://${cfg.dataDir}/hbase";
           "hbase.zookeeper.property.dataDir" = "${cfg.dataDir}/zookeeper";
         };
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           {
             "hbase.rootdir" = "file://''${config.${opt.dataDir}}/hbase";
             "hbase.zookeeper.property.dataDir" = "''${config.${opt.dataDir}}/zookeeper";
@@ -104,7 +101,7 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
