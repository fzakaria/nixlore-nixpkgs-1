From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fixup format module
Date: Thu, 01 Aug 2024 13:10:29 +0000
Message-ID: <331524.patch.7ebe5b836dc1@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/7ebe5b836dc12c2259b85f995dc82cead62a262b
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 .../web-apps/firefly-iii-data-importer.nix    | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index a917a0f95d05..8e39b1b040a1 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -1,10 +1,9 @@
 { config, lib, pkgs, ... }:
-let
-  cfg = config.services.firefly-iii.data-importer;
-in
-{
+let cfg = config.services.firefly-iii.data-importer;
+in {
   options.services.firefly-iii.data-importer = {
-    enable = lib.mkEnableOption { description = "Firefly-iii Data importer service"; };
+    enable =
+      lib.mkEnableOption { description = "Firefly-iii Data importer service"; };
 
     listenAddress = lib.mkOption {
       type = lib.types.str;
@@ -20,15 +19,13 @@ in
 
     settings = lib.mkOption {
       type = with lib.types; attrsOf anything;
-      default = {};
+      default = { };
       description = ''
         Configuration of the Firefly-iii Data importer service.
 
         See [the documentation](https://docs.firefly-iii.org/how-to/data-importer/how-to-configure/) for available options and default values.
       '';
-      example = {
-        FIREFLY_III_URL = "http://app.url:8000";
-      };
+      example = { FIREFLY_III_URL = "http://app.url:8000"; };
     };
   };
 
@@ -50,7 +47,9 @@ in
         # Initialize the storage directories
         cp -r ${pkgs.firefly-iii-data-importer}/storage/* $STORAGE_PATH/
         chmod -R 770 $STORAGE_PATH/
-        ${lib.getExe pkgs.php83} -S ${cfg.listenAddress}:${builtins.toString cfg.port} -t ${pkgs.firefly-iii-data-importer}/public
+        ${lib.getExe pkgs.php83} -S ${cfg.listenAddress}:${
+          builtins.toString cfg.port
+        } -t ${pkgs.firefly-iii-data-importer}/public
       '';
     };
   };
