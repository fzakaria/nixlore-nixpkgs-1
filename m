From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/53] nixos/services.radicale: remove `with lib;`
Date: Mon, 02 Dec 2024 23:42:08 +0000
Message-ID: <361256.patch.6b8142508e75@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/6b8142508e75621afa57e059a8fbfa172e7ea6fa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/radicale.nix  | 51 +++++++++----------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
index d210efe14b3c..5d6e80bca46a 100644
--- a/nixos/modules/services/networking/radicale.nix
+++ b/nixos/modules/services/networking/radicale.nix
@@ -4,14 +4,11 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.radicale;
 
   format = pkgs.formats.ini {
-    listToValue = concatMapStringsSep ", " (generators.mkValueStringDefault { });
+    listToValue = lib.concatMapStringsSep ", " (lib.generators.mkValueStringDefault { });
   };
 
   pkg = if cfg.package == null then pkgs.radicale else cfg.package;
@@ -24,24 +21,24 @@ let
 
   rightsFile = format.generate "radicale.rights" cfg.rights;
 
-  bindLocalhost = cfg.settings != { } && !hasAttrByPath [ "server" "hosts" ] cfg.settings;
+  bindLocalhost = cfg.settings != { } && !lib.hasAttrByPath [ "server" "hosts" ] cfg.settings;
 
 in
 {
   options.services.radicale = {
-    enable = mkEnableOption "Radicale CalDAV and CardDAV server";
+    enable = lib.mkEnableOption "Radicale CalDAV and CardDAV server";
 
-    package = mkOption {
+    package = lib.mkOption {
       description = "Radicale package to use.";
       # Default cannot be pkgs.radicale because non-null values suppress
       # warnings about incompatible configuration and storage formats.
-      type = with types; nullOr package // { inherit (package) description; };
+      type = with lib.types; nullOr package // { inherit (package) description; };
       default = null;
-      defaultText = literalExpression "pkgs.radicale";
+      defaultText = lib.literalExpression "pkgs.radicale";
     };
 
-    config = mkOption {
-      type = types.str;
+    config = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = ''
         Radicale configuration, this will set the service
@@ -51,7 +48,7 @@ in
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = format.type;
       default = { };
       description = ''
@@ -59,7 +56,7 @@ in
         <https://radicale.org/v3.html#configuration>.
         This option is mutually exclusive with {option}`config`.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         server = {
           hosts = [ "0.0.0.0:5232" "[::]:5232" ];
         };
@@ -74,7 +71,7 @@ in
       '';
     };
 
-    rights = mkOption {
+    rights = lib.mkOption {
       type = format.type;
       description = ''
         Configuration for Radicale's rights file. See
@@ -84,7 +81,7 @@ in
         {option}`settings.rights.file` to appropriate values.
       '';
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         root = {
           user = ".+";
           collection = "";
@@ -103,14 +100,14 @@ in
       '';
     };
 
-    extraArgs = mkOption {
-      type = types.listOf types.str;
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       description = "Extra arguments passed to the Radicale daemon.";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.settings == { } || cfg.config == "";
@@ -122,25 +119,25 @@ in
     ];
 
     warnings =
-      optional (cfg.package == null && versionOlder config.system.stateVersion "17.09") ''
+      lib.optional (cfg.package == null && lib.versionOlder config.system.stateVersion "17.09") ''
         The configuration and storage formats of your existing Radicale
         installation might be incompatible with the newest version.
         For upgrade instructions see
         https://radicale.org/2.1.html#documentation/migration-from-1xx-to-2xx.
         Set services.radicale.package to suppress this warning.
       ''
-      ++ optional (cfg.package == null && versionOlder config.system.stateVersion "20.09") ''
+      ++ lib.optional (cfg.package == null && lib.versionOlder config.system.stateVersion "20.09") ''
         The configuration format of your existing Radicale installation might be
         incompatible with the newest version.  For upgrade instructions see
         https://github.com/Kozea/Radicale/blob/3.0.6/NEWS.md#upgrade-checklist.
         Set services.radicale.package to suppress this warning.
       ''
-      ++ optional (cfg.config != "") ''
+      ++ lib.optional (cfg.config != "") ''
         The option services.radicale.config is deprecated.
         Use services.radicale.settings instead.
       '';
 
-    services.radicale.settings.rights = mkIf (cfg.rights != { }) {
+    services.radicale.settings.rights = lib.mkIf (cfg.rights != { }) {
       type = "from_file";
       file = toString rightsFile;
     };
@@ -160,13 +157,13 @@ in
       requires = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = concatStringsSep " " (
+        ExecStart = lib.concatStringsSep " " (
           [
             "${pkg}/bin/radicale"
             "-C"
             confFile
           ]
-          ++ (map escapeShellArg cfg.extraArgs)
+          ++ (map lib.escapeShellArg cfg.extraArgs)
         );
         User = "radicale";
         Group = "radicale";
@@ -179,8 +176,8 @@ in
           "/dev/urandom"
         ];
         DevicePolicy = "strict";
-        IPAddressAllow = mkIf bindLocalhost "localhost";
-        IPAddressDeny = mkIf bindLocalhost "any";
+        IPAddressAllow = lib.mkIf bindLocalhost "localhost";
+        IPAddressDeny = lib.mkIf bindLocalhost "any";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
         NoNewPrivileges = true;
@@ -197,7 +194,7 @@ in
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
         ProtectSystem = "strict";
-        ReadWritePaths = lib.optional (hasAttrByPath [
+        ReadWritePaths = lib.optional (lib.hasAttrByPath [
           "storage"
           "filesystem_folder"
         ] cfg.settings) cfg.settings.storage.filesystem_folder;
