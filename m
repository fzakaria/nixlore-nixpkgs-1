From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] nixos/services.surrealdb: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:11 +0000
Message-ID: <335603.patch.24f82fc6b5d4@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/24f82fc6b5d4feb059173c3f650890c1f473f951
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/surrealdb.nix  | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/databases/surrealdb.nix b/nixos/modules/services/databases/surrealdb.nix
index 2118312d5a1b..b88129ebc6f4 100644
--- a/nixos/modules/services/databases/surrealdb.nix
+++ b/nixos/modules/services/databases/surrealdb.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
 
   cfg = config.services.surrealdb;
@@ -8,12 +6,12 @@ in {
 
   options = {
     services.surrealdb = {
-      enable = mkEnableOption "SurrealDB, a scalable, distributed, collaborative, document-graph database, for the realtime web";
+      enable = lib.mkEnableOption "SurrealDB, a scalable, distributed, collaborative, document-graph database, for the realtime web";
 
-      package = mkPackageOption pkgs "surrealdb" { };
+      package = lib.mkPackageOption pkgs "surrealdb" { };
 
-      dbPath = mkOption {
-        type = types.str;
+      dbPath = lib.mkOption {
+        type = lib.types.str;
         description = ''
           The path that surrealdb will write data to. Use null for in-memory.
           Can be one of "memory", "file://:path", "tikv://:addr".
@@ -22,8 +20,8 @@ in {
         example = "memory";
       };
 
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         description = ''
           The host that surrealdb will connect to.
         '';
@@ -31,8 +29,8 @@ in {
         example = "127.0.0.1";
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         description = ''
           The port that surrealdb will connect to.
         '';
@@ -40,8 +38,8 @@ in {
         example = 8000;
       };
 
-      extraFlags = mkOption {
-        type = types.listOf types.str;
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         example = [ "--allow-all" "--auth" "--user root" "--pass root" ];
         description = ''
@@ -52,7 +50,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     # Used to connect to the running service
     environment.systemPackages = [ cfg.package ] ;
@@ -63,7 +61,7 @@ in {
       after = [ "network.target" ];
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/surreal start --bind ${cfg.host}:${toString cfg.port} ${escapeShellArgs cfg.extraFlags} -- ${cfg.dbPath}";
+        ExecStart = "${cfg.package}/bin/surreal start --bind ${cfg.host}:${toString cfg.port} ${lib.escapeShellArgs cfg.extraFlags} -- ${cfg.dbPath}";
         DynamicUser = true;
         Restart = "on-failure";
         StateDirectory = "surrealdb";
