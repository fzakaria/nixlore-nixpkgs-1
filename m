From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nixos/services.deliantra-server: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:38 +0000
Message-ID: <335603.patch.07d3ecf363d5@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/07d3ecf363d5f2dd35d3771dc5718f6497567a6d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/games/deliantra-server.nix       | 41 +++++++++----------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
index 401a453ba932..0bb9cea92c7e 100644
--- a/nixos/modules/services/games/deliantra-server.nix
+++ b/nixos/modules/services/games/deliantra-server.nix
@@ -1,21 +1,18 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.deliantra-server;
   serverPort = 13327;
 in {
   options.services.deliantra-server = {
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         If enabled, the Deliantra game server will be started at boot.
       '';
     };
 
-    package = mkPackageOption pkgs "deliantra-server" {
+    package = lib.mkPackageOption pkgs "deliantra-server" {
       extraDescription = ''
         ::: {.note}
         This will also be used for map/arch data, if you don't change {option}`dataDir`
@@ -23,10 +20,10 @@ in {
       '';
     };
 
-    dataDir = mkOption {
-      type = types.str;
+    dataDir = lib.mkOption {
+      type = lib.types.str;
       default = "${pkgs.deliantra-data}";
-      defaultText = literalExpression ''"''${pkgs.deliantra-data}"'';
+      defaultText = lib.literalExpression ''"''${pkgs.deliantra-data}"'';
       description = ''
         Where to store readonly data (maps, archetypes, sprites, etc).
         Note that if you plan to use the live map editor (rather than editing
@@ -36,8 +33,8 @@ in {
       '';
     };
 
-    stateDir = mkOption {
-      type = types.str;
+    stateDir = lib.mkOption {
+      type = lib.types.str;
       default = "/var/lib/deliantra";
       description = ''
         Where to store runtime data (save files, persistent items, etc).
@@ -49,16 +46,16 @@ in {
       '';
     };
 
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to open ports in the firewall for the server.
       '';
     };
 
-    configFiles = mkOption {
-      type = types.attrsOf types.str;
+    configFiles = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
       description = ''
         Contents of the server configuration files. These will be appended to
         the example configurations the server comes with and overwrite any
@@ -67,7 +64,7 @@ in {
         The example here is not comprehensive. See the files in
         /etc/deliantra-server after enabling this module for full documentation.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           dm_file = '''
             admin:secret_password:localhost
@@ -92,7 +89,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.users.deliantra = {
       description     = "Deliantra server daemon user";
       home            = cfg.stateDir;
@@ -113,8 +110,8 @@ in {
         text =
           # Deliantra doesn't come with a motd file, but respects it if present
           # in /etc.
-          (optionalString (name != "motd")
-            (fileContents "${cfg.package}/etc/deliantra-server/${name}"))
+          (lib.optionalString (name != "motd")
+            (lib.fileContents "${cfg.package}/etc/deliantra-server/${name}"))
           + "\n${value}";
       }) ({
         motd = "";
@@ -134,7 +131,7 @@ in {
         DELIANTRA_CONFDIR="/etc/deliantra-server";
       };
 
-      serviceConfig = mkMerge [
+      serviceConfig = lib.mkMerge [
         {
           ExecStart = "${cfg.package}/bin/deliantra-server";
           Restart = "always";
@@ -142,7 +139,7 @@ in {
           Group = "deliantra";
           WorkingDirectory = cfg.stateDir;
         }
-        (mkIf (cfg.stateDir == "/var/lib/deliantra") {
+        (lib.mkIf (cfg.stateDir == "/var/lib/deliantra") {
           StateDirectory = "deliantra";
         })
       ];
@@ -163,7 +160,7 @@ in {
       '';
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ serverPort ];
     };
   };
