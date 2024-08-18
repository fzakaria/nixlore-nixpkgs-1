From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nixos/services.dgraph: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:01 +0000
Message-ID: <335603.patch.626c4c1a2192@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/626c4c1a219297f974b81b890dfc62b36815473e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/dgraph.nix | 27 +++++++++------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/databases/dgraph.nix b/nixos/modules/services/databases/dgraph.nix
index 00a11d6b686e..20bc56df85a4 100644
--- a/nixos/modules/services/databases/dgraph.nix
+++ b/nixos/modules/services/databases/dgraph.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.dgraph;
   settingsFormat = pkgs.formats.json {};
@@ -53,11 +50,11 @@ in
 {
   options = {
     services.dgraph = {
-      enable = mkEnableOption "Dgraph native GraphQL database with a graph backend";
+      enable = lib.mkEnableOption "Dgraph native GraphQL database with a graph backend";
 
       package = lib.mkPackageOption pkgs "dgraph" { };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = settingsFormat.type;
         default = {};
         description = ''
@@ -66,15 +63,15 @@ in
       };
 
       alpha = {
-        host = mkOption {
-          type = types.str;
+        host = lib.mkOption {
+          type = lib.types.str;
           default = "localhost";
           description = ''
             The host which dgraph alpha will be run on.
           '';
         };
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 7080;
           description = ''
             The port which to run dgraph alpha on.
@@ -84,15 +81,15 @@ in
       };
 
       zero = {
-        host = mkOption {
-          type = types.str;
+        host = lib.mkOption {
+          type = lib.types.str;
           default = "localhost";
           description = ''
             The host which dgraph zero will be run on.
           '';
         };
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 5080;
           description = ''
             The port which to run dgraph zero on.
@@ -103,9 +100,9 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.dgraph.settings = {
-      badger.compression = mkDefault "zstd:3";
+      badger.compression = lib.mkDefault "zstd:3";
     };
 
     systemd.services.dgraph-zero = {
