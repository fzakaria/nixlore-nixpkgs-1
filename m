From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Use nixfmt-rfc-style to format nix files
Date: Thu, 01 Aug 2024 13:10:34 +0000
Message-ID: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/bbba240fbe009c0dbf427d09c4a01b5edf90a00c
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 .../web-apps/firefly-iii-data-importer.nix    | 24 ++++++++++++-------
 nixos/tests/firefly-iii-data-importer.nix     | 10 +++++---
 .../fi/firefly-iii-data-importer/package.nix  | 17 +++++++------
 3 files changed, 32 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 19b6ed8b0f9b..1420375d1d02 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -1,6 +1,13 @@
-{ pkgs, config, lib, ... }:
-let cfg = config.services.firefly-iii.data-importer;
-in {
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.firefly-iii.data-importer;
+in
+{
   options.services.firefly-iii.data-importer = {
     enable = lib.mkEnableOption "Firefly-iii Data importer service";
 
@@ -13,8 +20,7 @@ in {
     port = lib.mkOption {
       type = lib.types.port;
       default = 9000;
-      description =
-        "Port on which to serve the Firefly-iii Data importer service.";
+      description = "Port on which to serve the Firefly-iii Data importer service.";
     };
 
     settings = lib.mkOption {
@@ -25,7 +31,9 @@ in {
 
         See [the documentation](https://docs.firefly-iii.org/how-to/data-importer/how-to-configure/) for available options and default values.
       '';
-      example = { FIREFLY_III_URL = "http://app.url:8000"; };
+      example = {
+        FIREFLY_III_URL = "http://app.url:8000";
+      };
     };
   };
 
@@ -47,9 +55,7 @@ in {
         # Initialize the storage directories
         cp -r ${pkgs.firefly-iii-data-importer}/storage/* $STORAGE_PATH/
         chmod -R 770 $STORAGE_PATH/
-        ${lib.getExe pkgs.php83} -S ${cfg.listenAddress}:${
-          builtins.toString cfg.port
-        } -t ${pkgs.firefly-iii-data-importer}/public
+        ${lib.getExe pkgs.php83} -S ${cfg.listenAddress}:${builtins.toString cfg.port} -t ${pkgs.firefly-iii-data-importer}/public
       '';
     };
   };
diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
index f620fdb1c939..9d3f06f21bda 100644
--- a/nixos/tests/firefly-iii-data-importer.nix
+++ b/nixos/tests/firefly-iii-data-importer.nix
@@ -1,8 +1,11 @@
-import ./make-test-python.nix ({ pkgs, ... }:
+import ./make-test-python.nix (
+  { pkgs, ... }:
 
   {
     name = "firefly-iii-data-importer";
-    meta = with pkgs.lib.maintainers; { maintainers = [ litchipi ]; };
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ litchipi ];
+    };
 
     nodes = {
       server = {
@@ -19,4 +22,5 @@ import ./make-test-python.nix ({ pkgs, ... }:
       server.wait_for_open_port(9001)
       server.succeed("curl --fail http://localhost:9001")
     '';
-  })
+  }
+)
diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
index fe9c8285eece..c95232573551 100644
--- a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
+++ b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
@@ -1,20 +1,23 @@
-{
-  stdenv,
-  unzip,
-}: let
+{ stdenv, unzip }:
+let
   version = "1.5.2";
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "firefly-iii-data-importer";
   inherit version;
 
-  src = builtins.fetchurl { 
+  src = builtins.fetchurl {
     url = "https://github.com/firefly-iii/data-importer/releases/download/v${version}/DataImporter-v${version}.zip";
     sha256 = "sha256:1ssxhgd6x4lp8ak5zkgj02hvpvdsgxafli9syb9lwrkkr9z8lyyg";
   };
 
   buildInputs = [ unzip ];
 
-  phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+  phases = [
+    "unpackPhase"
+    "patchPhase"
+    "installPhase"
+  ];
 
   unpackPhase = ''
     unzip $src
