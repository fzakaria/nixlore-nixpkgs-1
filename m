From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/48] nixos/services.syncplay: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:08 +0000
Message-ID: <361257.patch.7f2bc3c54fc6@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/7f2bc3c54fc6e74cfe735783bf6e84106b7b4708
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncplay.nix  | 157 +++++++++---------
 1 file changed, 77 insertions(+), 80 deletions(-)

diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index 22808248abbc..84076219631e 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -1,59 +1,56 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.syncplay;
 
   cmdArgs =
     [ "--port" cfg.port ]
-    ++ optionals (cfg.isolateRooms) [ "--isolate-rooms" ]
-    ++ optionals (!cfg.ready) [ "--disable-ready" ]
-    ++ optionals (!cfg.chat) [ "--disable-chat" ]
-    ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
-    ++ optionals (cfg.motdFile != null) [ "--motd-file" cfg.motdFile ]
-    ++ optionals (cfg.roomsDBFile != null) [ "--rooms-db-file" cfg.roomsDBFile ]
-    ++ optionals (cfg.permanentRoomsFile != null) [ "--permanent-rooms-file" cfg.permanentRoomsFile ]
+    ++ lib.optionals (cfg.isolateRooms) [ "--isolate-rooms" ]
+    ++ lib.optionals (!cfg.ready) [ "--disable-ready" ]
+    ++ lib.optionals (!cfg.chat) [ "--disable-chat" ]
+    ++ lib.optionals (cfg.salt != null) [ "--salt" cfg.salt ]
+    ++ lib.optionals (cfg.motdFile != null) [ "--motd-file" cfg.motdFile ]
+    ++ lib.optionals (cfg.roomsDBFile != null) [ "--rooms-db-file" cfg.roomsDBFile ]
+    ++ lib.optionals (cfg.permanentRoomsFile != null) [ "--permanent-rooms-file" cfg.permanentRoomsFile ]
     ++ [ "--max-chat-message-length" cfg.maxChatMessageLength ]
     ++ [ "--max-username-length" cfg.maxUsernameLength ]
-    ++ optionals (cfg.statsDBFile != null) [ "--stats-db-file" cfg.statsDBFile ]
-    ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ]
-    ++ optionals cfg.ipv4Only [ "--ipv4-only" ]
-    ++ optionals cfg.ipv6Only [ "--ipv6-only" ]
-    ++ optionals (cfg.interfaceIpv4 != "") [ "--interface-ipv4" cfg.interfaceIpv4 ]
-    ++ optionals (cfg.interfaceIpv6 != "") [ "--interface-ipv6" cfg.interfaceIpv6 ]
+    ++ lib.optionals (cfg.statsDBFile != null) [ "--stats-db-file" cfg.statsDBFile ]
+    ++ lib.optionals (cfg.certDir != null) [ "--tls" cfg.certDir ]
+    ++ lib.optionals cfg.ipv4Only [ "--ipv4-only" ]
+    ++ lib.optionals cfg.ipv6Only [ "--ipv6-only" ]
+    ++ lib.optionals (cfg.interfaceIpv4 != "") [ "--interface-ipv4" cfg.interfaceIpv4 ]
+    ++ lib.optionals (cfg.interfaceIpv6 != "") [ "--interface-ipv6" cfg.interfaceIpv6 ]
     ++ cfg.extraArgs;
 
-  useACMEHostDir = optionalString (cfg.useACMEHost != null) config.security.acme.certs.${cfg.useACMEHost}.directory;
+  useACMEHostDir = lib.optionalString (cfg.useACMEHost != null) config.security.acme.certs.${cfg.useACMEHost}.directory;
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "syncplay" "user" ]
+    (lib.mkRemovedOptionModule [ "services" "syncplay" "user" ]
       "The syncplay service now uses DynamicUser, override the systemd unit settings if you need the old functionality.")
-    (mkRemovedOptionModule [ "services" "syncplay" "group" ]
+    (lib.mkRemovedOptionModule [ "services" "syncplay" "group" ]
       "The syncplay service now uses DynamicUser, override the systemd unit settings if you need the old functionality.")
   ];
 
   options = {
     services.syncplay = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           If enabled, start the Syncplay server.
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8999;
         description = ''
           TCP port to bind to.
         '';
       };
 
-      passwordFile = mkOption {
-        type = types.nullOr types.path;
+      passwordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           Path to the file that contains the server password. If
@@ -61,32 +58,32 @@ in
         '';
       };
 
-      isolateRooms = mkOption {
-        type = types.bool;
+      isolateRooms = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable room isolation.
         '';
       };
 
-      ready = mkOption {
-        type = types.bool;
+      ready = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Check readiness of users.
         '';
       };
 
-      chat = mkOption {
-        type = types.bool;
+      chat = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Chat with users in the same room.
         '';
       };
 
-      salt = mkOption {
-        type = types.nullOr types.str;
+      salt = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Salt to allow room operator passwords generated by this server
@@ -97,8 +94,8 @@ in
         '';
       };
 
-      saltFile = mkOption {
-        type = types.nullOr types.path;
+      saltFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           Path to the file that contains the server salt.  This allows room
@@ -109,8 +106,8 @@ in
         '';
       };
 
-      motd = mkOption {
-        type = types.nullOr types.str;
+      motd = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Text to display when users join. The motd will be readable in the nix store
@@ -119,18 +116,18 @@ in
         '';
       };
 
-      motdFile = mkOption {
-        type = types.nullOr types.str;
+      motdFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = if cfg.motd != null then (builtins.toFile "motd" cfg.motd) else null;
-        defaultText = literalExpression ''if services.syncplay.motd != null then (builtins.toFile "motd" services.syncplay.motd) else null'';
+        defaultText = lib.literalExpression ''if services.syncplay.motd != null then (builtins.toFile "motd" services.syncplay.motd) else null'';
         description = ''
           Path to text to display when users join.
           Will override {option}`services.syncplay.motd`.
         '';
       };
 
-      roomsDBFile = mkOption {
-        type = types.nullOr types.str;
+      roomsDBFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "rooms.db";
         description = ''
@@ -139,8 +136,8 @@ in
         '';
       };
 
-      permanentRooms = mkOption {
-        type = types.listOf types.str;
+      permanentRooms = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           List of rooms that will be listed even if the room is empty.
@@ -148,10 +145,10 @@ in
         '';
       };
 
-      permanentRoomsFile = mkOption {
-        type = types.nullOr types.str;
+      permanentRoomsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = if cfg.permanentRooms != [ ] then (builtins.toFile "perm" (builtins.concatStringsSep "\n" cfg.permanentRooms)) else null;
-        defaultText = literalExpression ''if services.syncplay.permanentRooms != [ ] then (builtins.toFile "perm" (builtins.concatStringsSep "\n" services.syncplay.permanentRooms)) else null'';
+        defaultText = lib.literalExpression ''if services.syncplay.permanentRooms != [ ] then (builtins.toFile "perm" (builtins.concatStringsSep "\n" services.syncplay.permanentRooms)) else null'';
         description = ''
           File with list of rooms that will be listed even if the room is empty,
           newline delimited.
@@ -159,24 +156,24 @@ in
         '';
       };
 
-      maxChatMessageLength = mkOption {
-        type = types.ints.unsigned;
+      maxChatMessageLength = lib.mkOption {
+        type = lib.types.ints.unsigned;
         default = 150;
         description = ''
           Maximum number of characters in a chat message.
         '';
       };
 
-      maxUsernameLength = mkOption {
-        type = types.ints.unsigned;
+      maxUsernameLength = lib.mkOption {
+        type = lib.types.ints.unsigned;
         default = 16;
         description = ''
           Maximum number of characters in a username.
         '';
       };
 
-      statsDBFile = mkOption {
-        type = types.nullOr types.str;
+      statsDBFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "stats.db";
         description = ''
@@ -185,8 +182,8 @@ in
         '';
       };
 
-      certDir = mkOption {
-        type = types.nullOr types.path;
+      certDir = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           TLS certificates directory to use for encryption. See
@@ -194,8 +191,8 @@ in
         '';
       };
 
-      useACMEHost = mkOption {
-        type = types.nullOr types.str;
+      useACMEHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "syncplay.example.com";
         description = ''
@@ -205,50 +202,50 @@ in
         '';
       };
 
-      ipv4Only = mkOption {
-        type = types.bool;
+      ipv4Only = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Listen only on IPv4 when strting the server.
         '';
       };
 
-      ipv6Only = mkOption {
-        type = types.bool;
+      ipv6Only = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Listen only on IPv6 when strting the server.
         '';
       };
 
-      interfaceIpv4 = mkOption {
-        type = types.str;
+      interfaceIpv4 = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           The IP address to bind to for IPv4. Leaving it empty defaults to using all.
         '';
       };
 
-      interfaceIpv6 = mkOption {
-        type = types.str;
+      interfaceIpv6 = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           The IP address to bind to for IPv6. Leaving it empty defaults to using all.
         '';
       };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           Additional arguments to be passed to the service.
         '';
       };
 
-      package = mkOption {
-        type = types.package;
+      package = lib.mkOption {
+        type = lib.types.package;
         default = pkgs.syncplay-nogui;
-        defaultText = literalExpression "pkgs.syncplay-nogui";
+        defaultText = lib.literalExpression "pkgs.syncplay-nogui";
         description = ''
           Package to use for syncplay.
         '';
@@ -256,7 +253,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.salt == null || cfg.saltFile == null;
@@ -272,10 +269,10 @@ in
       }
     ];
 
-    warnings = optional (cfg.interfaceIpv4 != "" && cfg.ipv6Only) "You have specified services.syncplay.interfaceIpv4 but IPv4 is disabled by services.syncplay.ipv6Only."
-      ++ optional (cfg.interfaceIpv6 != "" && cfg.ipv4Only) "You have specified services.syncplay.interfaceIpv6 but IPv6 is disabled by services.syncplay.ipv4Only.";
+    warnings = lib.optional (cfg.interfaceIpv4 != "" && cfg.ipv6Only) "You have specified services.syncplay.interfaceIpv4 but IPv4 is disabled by services.syncplay.ipv6Only."
+      ++ lib.optional (cfg.interfaceIpv6 != "" && cfg.ipv4Only) "You have specified services.syncplay.interfaceIpv6 but IPv6 is disabled by services.syncplay.ipv4Only.";
 
-    security.acme.certs = mkIf (cfg.useACMEHost != null) {
+    security.acme.certs = lib.mkIf (cfg.useACMEHost != null) {
       "${cfg.useACMEHost}".reloadServices = [ "syncplay.service" ];
     };
 
@@ -290,9 +287,9 @@ in
         DynamicUser = true;
         StateDirectory = "syncplay";
         WorkingDirectory = "%S/syncplay";
-        LoadCredential = optional (cfg.passwordFile != null) "password:${cfg.passwordFile}"
-          ++ optional (cfg.saltFile != null) "salt:${cfg.saltFile}"
-          ++ optionals (cfg.useACMEHost != null) [
+        LoadCredential = lib.optional (cfg.passwordFile != null) "password:${cfg.passwordFile}"
+          ++ lib.optional (cfg.saltFile != null) "salt:${cfg.saltFile}"
+          ++ lib.optionals (cfg.useACMEHost != null) [
           "cert.pem:${useACMEHostDir}/cert.pem"
           "privkey.pem:${useACMEHostDir}/key.pem"
           "chain.pem:${useACMEHostDir}/chain.pem"
@@ -300,13 +297,13 @@ in
       };
 
       script = ''
-        ${optionalString (cfg.passwordFile != null) ''
+        ${lib.optionalString (cfg.passwordFile != null) ''
           export SYNCPLAY_PASSWORD=$(cat "''${CREDENTIALS_DIRECTORY}/password")
         ''}
-        ${optionalString (cfg.saltFile != null) ''
+        ${lib.optionalString (cfg.saltFile != null) ''
           export SYNCPLAY_SALT=$(cat "''${CREDENTIALS_DIRECTORY}/salt")
         ''}
-        exec ${cfg.package}/bin/syncplay-server ${escapeShellArgs cmdArgs} ${optionalString (cfg.useACMEHost != null) "--tls $CREDENTIALS_DIRECTORY"}
+        exec ${cfg.package}/bin/syncplay-server ${lib.escapeShellArgs cmdArgs} ${lib.optionalString (cfg.useACMEHost != null) "--tls $CREDENTIALS_DIRECTORY"}
       '';
     };
   };
