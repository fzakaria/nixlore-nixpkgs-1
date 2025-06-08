From: "e0" <eliasoderso@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/kutt: suggestions added
Date: Sun, 08 Jun 2025 16:14:20 +0000
Message-ID: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
In-Reply-To: <415055@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055/commits/a3ea2d87e74ceaa56a1023c3bd27a6b70616f9e9
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kutt.nix | 45 ++++++++++++------------
 pkgs/by-name/ku/kutt/package.nix         |  8 +++--
 2 files changed, 29 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
index 53fd2635f3ff..38d5a72e1427 100644
--- a/nixos/modules/services/web-apps/kutt.nix
+++ b/nixos/modules/services/web-apps/kutt.nix
@@ -8,23 +8,24 @@
 let
   cfg = config.services.kutt;
 
-  settings = lib.attrsets.mapAttrs (name: value: toString value) (
-    lib.mkMerge ([
-      cfg.settings
-      (lib.optionalAttrs cfg.configureRedis {
-        REDIS_ENABLED = "true";
-      })
-      (lib.optionalAttrs cfg.configureNginx {
-        TRUST_PROXY = "true";
-      })
-      (lib.optionalAttrs cfg.configurePostgres {
-        DB_CLIENT = "pg";
-        DB_HOST = "/run/postgresql";
-        DB_NAME = cfg.user;
-        DB_USER = cfg.user;
-      })
-    ])
-  );
+  settings =
+    lib.attrsets.mapAttrs
+      (name: value: if (builtins.typeOf value == "bool") then lib.boolToString value else toString value)
+      (
+        cfg.settings
+        // lib.optionalAttrs cfg.configureRedis {
+          REDIS_ENABLED = "true";
+        }
+        // lib.optionalAttrs cfg.configureNginx {
+          TRUST_PROXY = "true";
+        }
+        // lib.optionalAttrs cfg.configurePostgres {
+          DB_CLIENT = "pg";
+          DB_HOST = "/run/postgresql";
+          DB_NAME = cfg.user;
+          DB_USER = cfg.user;
+        }
+      );
 
 in
 {
@@ -67,9 +68,9 @@ in
         description = "Group account under which the Kutt service runs.";
       };
 
-      configureRedis = mkEnableOption "Whether to configure Kutt to use a local Redis server";
-      configurePostgres = mkEnableOption "Whether to configure Kutt to use the the local postgresql server";
-      configureNginx = mkEnableOption "Whether to configure Kutt to use nginx as reverse proxy";
+      configureRedis = mkEnableOption "the use of a local Redis server with Kutt";
+      configurePostgres = mkEnableOption "the use of a local PostgreSQL database with Kutt";
+      configureNginx = mkEnableOption "the use of Nginx as a reverse proxy for Kutt";
 
       settings = mkOption {
         default = { };
@@ -125,8 +126,8 @@ in
       wants = [ "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
 
-      preStart = "${cfg.package}/bin/kutt-knex migrate:latest";
-      script = "${cfg.package}/bin/kutt --production";
+      preStart = "${lib.getExe' cfg.package "kutt-knex"} migrate:latest";
+      script = "${lib.getExe cfg.package} --production";
 
       environment = settings;
 
diff --git a/pkgs/by-name/ku/kutt/package.nix b/pkgs/by-name/ku/kutt/package.nix
index 6c64491cc6e0..6a92e415b78c 100644
--- a/pkgs/by-name/ku/kutt/package.nix
+++ b/pkgs/by-name/ku/kutt/package.nix
@@ -21,8 +21,12 @@ buildNpmPackage (finalAttrs: {
   npmPackFlags = [ "--ignore-scripts" ];
 
   postInstall = ''
-    makeWrapper ${pkgs.nodejs_22}/bin/node $out/bin/kutt --chdir $out/lib/node_modules/kutt --add-flag server/server.js
-    makeWrapper $out/lib/node_modules/kutt/node_modules/.bin/knex $out/bin/kutt-knex --chdir $out/lib/node_modules/kutt
+    makeWrapper ${lib.getExe pkgs.nodejs} $out/bin/kutt \
+      --chdir $out/lib/node_modules/kutt \
+      --add-flag server/server.js
+
+    makeWrapper $out/lib/node_modules/kutt/node_modules/.bin/knex $out/bin/kutt-knex \
+      --chdir $out/lib/node_modules/kutt
   '';
 
   meta = {
