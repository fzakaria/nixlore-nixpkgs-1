From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] nixos/services.spark: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:42 +0000
Message-ID: <335631.patch.400d31aeb54e@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/400d31aeb54e8f5115f7934c43177faa48765d35
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/spark/default.nix        | 45 +++++++++----------
 1 file changed, 22 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/cluster/spark/default.nix b/nixos/modules/services/cluster/spark/default.nix
index 7a3f768471c2..c4ebd3424392 100644
--- a/nixos/modules/services/cluster/spark/default.nix
+++ b/nixos/modules/services/cluster/spark/default.nix
@@ -2,20 +2,19 @@
 let
   cfg = config.services.spark;
 in
-with lib;
 {
   options = {
     services.spark = {
       master = {
-        enable = mkEnableOption "Spark master service";
-        bind = mkOption {
-          type = types.str;
+        enable = lib.mkEnableOption "Spark master service";
+        bind = lib.mkOption {
+          type = lib.types.str;
           description = "Address the spark master binds to.";
           default = "127.0.0.1";
           example = "0.0.0.0";
         };
-        restartIfChanged  = mkOption {
-          type = types.bool;
+        restartIfChanged  = lib.mkOption {
+          type = lib.types.bool;
           description = ''
             Automatically restart master service on config change.
             This can be set to false to defer restarts on clusters running critical applications.
@@ -24,8 +23,8 @@ with lib;
           '';
           default = true;
         };
-        extraEnvironment = mkOption {
-          type = types.attrsOf types.str;
+        extraEnvironment = lib.mkOption {
+          type = lib.types.attrsOf lib.types.str;
           description = "Extra environment variables to pass to spark master. See spark-standalone documentation.";
           default = {};
           example = {
@@ -35,19 +34,19 @@ with lib;
         };
       };
       worker = {
-        enable = mkEnableOption "Spark worker service";
-        workDir = mkOption {
-          type = types.path;
+        enable = lib.mkEnableOption "Spark worker service";
+        workDir = lib.mkOption {
+          type = lib.types.path;
           description = "Spark worker work dir.";
           default = "/var/lib/spark";
         };
-        master = mkOption {
-          type = types.str;
+        master = lib.mkOption {
+          type = lib.types.str;
           description = "Address of the spark master.";
           default = "127.0.0.1:7077";
         };
-        restartIfChanged  = mkOption {
-          type = types.bool;
+        restartIfChanged  = lib.mkOption {
+          type = lib.types.bool;
           description = ''
             Automatically restart worker service on config change.
             This can be set to false to defer restarts on clusters running critical applications.
@@ -56,8 +55,8 @@ with lib;
           '';
           default = true;
         };
-        extraEnvironment = mkOption {
-          type = types.attrsOf types.str;
+        extraEnvironment = lib.mkOption {
+          type = lib.types.attrsOf lib.types.str;
           description = "Extra environment variables to pass to spark worker.";
           default = {};
           example = {
@@ -66,18 +65,18 @@ with lib;
           };
         };
       };
-      confDir = mkOption {
-        type = types.path;
+      confDir = lib.mkOption {
+        type = lib.types.path;
         description = "Spark configuration directory. Spark will use the configuration files (spark-defaults.conf, spark-env.sh, log4j.properties, etc) from this directory.";
         default = "${cfg.package}/conf";
-        defaultText = literalExpression ''"''${package}/conf"'';
+        defaultText = lib.literalExpression ''"''${package}/conf"'';
       };
-      logDir = mkOption {
-        type = types.path;
+      logDir = lib.mkOption {
+        type = lib.types.path;
         description = "Spark log directory.";
         default = "/var/log/spark";
       };
-      package = mkPackageOption pkgs "spark" {
+      package = lib.mkPackageOption pkgs "spark" {
         example = ''
           spark.overrideAttrs (super: rec {
             pname = "spark";
