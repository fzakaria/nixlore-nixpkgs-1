From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] nixos/services.garage: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:35 +0000
Message-ID: <337799.patch.23fc1ef99ab3@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/23fc1ef99ab33edd9e26b259a5f59e98ec492eef
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/garage.nix | 47 +++++++++----------
 1 file changed, 22 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index bfc3fed4a2a5..757d6f01fe81 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.garage;
   toml = pkgs.formats.toml { };
@@ -14,22 +11,22 @@ let
 
   anyHasPrefix =
     prefix: strOrList:
-    if isString strOrList then
-      hasPrefix prefix strOrList
+    if lib.isString strOrList then
+      lib.hasPrefix prefix strOrList
     else
-      any ({ path, ... }: hasPrefix prefix path) strOrList;
+      lib.any ({ path, ... }: lib.hasPrefix prefix path) strOrList;
 in
 {
   meta = {
     doc = ./garage.md;
-    maintainers = [ maintainers.mjm ];
+    maintainers = [ lib.maintainers.mjm ];
   };
 
   options.services.garage = {
-    enable = mkEnableOption "Garage Object Storage (S3 compatible)";
+    enable = lib.mkEnableOption "Garage Object Storage (S3 compatible)";
 
-    extraEnvironment = mkOption {
-      type = types.attrsOf types.str;
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
       description = "Extra environment variables to pass to the Garage server.";
       default = { };
       example = {
@@ -37,14 +34,14 @@ in
       };
     };
 
-    environmentFile = mkOption {
-      type = types.nullOr types.path;
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       description = "File containing environment variables to be passed to the Garage server.";
       default = null;
     };
 
-    logLevel = mkOption {
-      type = types.enum ([
+    logLevel = lib.mkOption {
+      type = lib.types.enum ([
         "error"
         "warn"
         "info"
@@ -56,18 +53,18 @@ in
       description = "Garage log level, see <https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server> for examples.";
     };
 
-    settings = mkOption {
-      type = types.submodule {
+    settings = lib.mkOption {
+      type = lib.types.submodule {
         freeformType = toml.type;
 
         options = {
-          metadata_dir = mkOption {
+          metadata_dir = lib.mkOption {
             default = "/var/lib/garage/meta";
-            type = types.path;
+            type = lib.types.path;
             description = "The metadata directory, put this on a fast disk (e.g. SSD) if possible.";
           };
 
-          data_dir = mkOption {
+          data_dir = lib.mkOption {
             default = "/var/lib/garage/data";
             example = [
               {
@@ -75,7 +72,7 @@ in
                 capacity = "2T";
               }
             ];
-            type = with types; either path (listOf attrs);
+            type = with lib.types; either path (listOf attrs);
             description = ''
               The directory in which Garage will store the data blocks of objects. This folder can be placed on an HDD.
               Since v0.9.0, Garage supports multiple data directories, refer to https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#data_dir for the exact format.
@@ -86,13 +83,13 @@ in
       description = "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";
     };
 
-    package = mkOption {
-      type = types.package;
+    package = lib.mkOption {
+      type = lib.types.package;
       description = "Garage package to use, needs to be set explicitly. If you are upgrading from a major version, please read NixOS and Garage release notes for upgrade instructions.";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc."garage.toml" = {
       source = configFile;
     };
@@ -128,9 +125,9 @@ in
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/garage server";
 
-        StateDirectory = mkIf (
+        StateDirectory = lib.mkIf (
           anyHasPrefix "/var/lib/garage" cfg.settings.data_dir
-          || hasPrefix "/var/lib/garage" cfg.settings.metadata_dir
+          || lib.hasPrefix "/var/lib/garage" cfg.settings.metadata_dir
         ) "garage";
         DynamicUser = lib.mkDefault true;
         ProtectHome = true;
