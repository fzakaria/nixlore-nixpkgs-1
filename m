From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/healthchecks: add configurePostgres option
Date: Mon, 03 Mar 2025 23:46:03 +0000
Message-ID: <386877.patch.51b454284f65@nixpkgs.nixlore.dev>
In-Reply-To: <386877@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877/commits/51b454284f6549c5cab8c45a2a9dda46d2b3e220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/healthchecks.nix        | 55 +++++++++++++++++--
 1 file changed, 49 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index 866e59ffbf83..39f6daa5405e 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -3,7 +3,6 @@
   lib,
   options,
   pkgs,
-  buildEnv,
   ...
 }:
 
@@ -45,6 +44,12 @@ in
 
     package = mkPackageOption pkgs "healthchecks" { };
 
+    configurePostgres = mkOption {
+      default = false;
+      example = true;
+      description = "Whether to configure and create a local PostgreSQL database.";
+    };
+
     user = mkOption {
       default = defaultUser;
       type = types.str;
@@ -171,17 +176,29 @@ in
               "postgres"
               "mysql"
             ];
-            default = "sqlite";
+            default = if config.services.healthchecks.configurePostgres then "postgres" else "sqlite";
+            defaultText = ''
+              if config.services.healthchecks.configurePostgres then "postgres" else "sqlite"
+            '';
             description = "Database engine to use.";
           };
 
           DB_NAME = mkOption {
             type = types.str;
-            default = if settings.config.DB == "sqlite" then "${cfg.dataDir}/healthchecks.sqlite" else "hc";
+            default =
+              if settings.config.DB == "sqlite" then
+                "${cfg.dataDir}/healthchecks.sqlite"
+              else if config.services.healthchecks.configurePostgres then
+                "healthchecks"
+              else
+                "hc";
             defaultText = lib.literalExpression ''
-              if config.${settings.options.DB} == "sqlite"
-              then "''${config.${opt.dataDir}}/healthchecks.sqlite"
-              else "hc"
+              if config.${settings.options.DB} == "sqlite" then
+                "''${config.${opt.dataDir}}/healthchecks.sqlite"
+              else if config.services.healthchecks.configurePostgres then
+                "healthchecks"
+              else
+                "hc"
             '';
             description = "Database name.";
           };
@@ -191,8 +208,34 @@ in
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.configurePostgres -> cfg.user == defaultUser;
+        message = "services.healthchecks.configurePostgres requires using the default user in services.healthchecks.user";
+      }
+    ];
+
     environment.systemPackages = [ healthchecksManageScript ];
 
+    services = {
+      healthchecks.settings = lib.mkif cfg.configurePostgres {
+        DB = "postgres";
+        DB_CONN_MAX_AGE = "None";
+        DB_HOST = "/run/postgresql";
+        DB_NAME = "healthchecks";
+        DB_USER = "healthchecks";
+      };
+      postgresql = lib.mkIf cfg.configurePostgres {
+        ensureDatabases = [ "healthchecks" ];
+        ensureUsers = [
+          {
+            name = "healthchecks";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    };
+
     systemd.targets.healthchecks = {
       description = "Target for all Healthchecks services";
       wantedBy = [ "multi-user.target" ];
