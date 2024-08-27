From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/53] nixos/services.node-red: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:14 +0000
Message-ID: <337799.patch.a86ace67bfdc@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/a86ace67bfdc148c60985fad937ae1809e0413a7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/node-red.nix | 61 ++++++++++----------
 1 file changed, 29 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
index 1b999e7abc86..1716920b899d 100644
--- a/nixos/modules/services/web-apps/node-red.nix
+++ b/nixos/modules/services/web-apps/node-red.nix
@@ -4,29 +4,26 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.node-red;
   defaultUser = "node-red";
 in
 {
   options.services.node-red = {
-    enable = mkEnableOption "the Node-RED service";
+    enable = lib.mkEnableOption "the Node-RED service";
 
-    package = mkPackageOption pkgs [ "node-red" ] { };
+    package = lib.mkPackageOption pkgs [ "node-red" ] { };
 
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Open ports in the firewall for the server.
       '';
     };
 
-    withNpmAndGcc = mkOption {
-      type = types.bool;
+    withNpmAndGcc = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Give Node-RED access to NPM and GCC at runtime, so 'Nodes' can be
@@ -34,10 +31,10 @@ in
       '';
     };
 
-    configFile = mkOption {
-      type = types.path;
+    configFile = lib.mkOption {
+      type = lib.types.path;
       default = "${cfg.package}/lib/node_modules/node-red/packages/node_modules/node-red/settings.js";
-      defaultText = literalExpression ''"''${package}/lib/node_modules/node-red/packages/node_modules/node-red/settings.js"'';
+      defaultText = lib.literalExpression ''"''${package}/lib/node_modules/node-red/packages/node_modules/node-red/settings.js"'';
       description = ''
         Path to the JavaScript configuration file.
         See <https://github.com/node-red/node-red/blob/master/packages/node_modules/node-red/settings.js>
@@ -45,14 +42,14 @@ in
       '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 1880;
       description = "Listening port.";
     };
 
-    user = mkOption {
-      type = types.str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = defaultUser;
       description = ''
         User under which Node-RED runs.If left as the default value this user
@@ -61,8 +58,8 @@ in
       '';
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = defaultUser;
       description = ''
         Group under which Node-RED runs.If left as the default value this group
@@ -71,8 +68,8 @@ in
       '';
     };
 
-    userDir = mkOption {
-      type = types.path;
+    userDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/node-red";
       description = ''
         The directory to store all user data, such as flow and credential files and all library data. If left
@@ -82,17 +79,17 @@ in
       '';
     };
 
-    safe = mkOption {
-      type = types.bool;
+    safe = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = "Whether to launch Node-RED in --safe mode.";
     };
 
-    define = mkOption {
-      type = types.attrs;
+    define = lib.mkOption {
+      type = lib.types.attrs;
       default = { };
       description = "List of settings.js overrides to pass via -D to Node-RED.";
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "logging.console.level" = "trace";
         }
@@ -100,19 +97,19 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    users.users = optionalAttrs (cfg.user == defaultUser) {
+  config = lib.mkIf cfg.enable {
+    users.users = lib.optionalAttrs (cfg.user == defaultUser) {
       ${defaultUser} = {
         isSystemUser = true;
         group = defaultUser;
       };
     };
 
-    users.groups = optionalAttrs (cfg.group == defaultUser) {
+    users.groups = lib.optionalAttrs (cfg.group == defaultUser) {
       ${defaultUser} = { };
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
 
@@ -127,18 +124,18 @@ in
         pkgs.nodejs
         pkgs.gcc
       ];
-      serviceConfig = mkMerge [
+      serviceConfig = lib.mkMerge [
         {
           User = cfg.user;
           Group = cfg.group;
           ExecStart = "${cfg.package}/bin/node-red ${pkgs.lib.optionalString cfg.safe "--safe"} --settings ${cfg.configFile} --port ${toString cfg.port} --userDir ${cfg.userDir} ${
-            concatStringsSep " " (mapAttrsToList (name: value: "-D ${name}=${value}") cfg.define)
+            lib.concatStringsSep " " (lib.mapAttrsToList (name: value: "-D ${name}=${value}") cfg.define)
           }";
           PrivateTmp = true;
           Restart = "always";
           WorkingDirectory = cfg.userDir;
         }
-        (mkIf (cfg.userDir == "/var/lib/node-red") { StateDirectory = "node-red"; })
+        (lib.mkIf (cfg.userDir == "/var/lib/node-red") { StateDirectory = "node-red"; })
       ];
     };
   };
