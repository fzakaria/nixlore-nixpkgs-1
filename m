From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] nixos/services.biboumi: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:23 +0000
Message-ID: <335631.patch.42facf73b7c7@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/42facf73b7c7a7ee9dc9fd9597f046c0b5840d92
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/biboumi.nix | 89 +++++++++----------
 1 file changed, 44 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index d92290626c31..33cb1d95bc51 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -1,62 +1,61 @@
 { config, lib, pkgs, options, ... }:
-with lib;
 let
   cfg = config.services.biboumi;
   inherit (config.environment) etc;
   rootDir = "/run/biboumi/mnt-root";
   stateDir = "/var/lib/biboumi";
   settingsFile = pkgs.writeText "biboumi.cfg" (
-    generators.toKeyValue {
+    lib.generators.toKeyValue {
       mkKeyValue = k: v:
-        lib.optionalString (v != null) (generators.mkKeyValueDefault {} "=" k v);
+        lib.optionalString (v != null) (lib.generators.mkKeyValueDefault {} "=" k v);
     } cfg.settings);
   need_CAP_NET_BIND_SERVICE = cfg.settings.identd_port != 0 && cfg.settings.identd_port < 1024;
 in
 {
   options = {
     services.biboumi = {
-      enable = mkEnableOption "the Biboumi XMPP gateway to IRC";
+      enable = lib.mkEnableOption "the Biboumi XMPP gateway to IRC";
 
-      settings = mkOption {
+      settings = lib.mkOption {
         description = ''
           See [biboumi 8.5](https://lab.louiz.org/louiz/biboumi/blob/8.5/doc/biboumi.1.rst)
           for documentation.
         '';
         default = {};
-        type = types.submodule {
-          freeformType = with types;
+        type = lib.types.submodule {
+          freeformType = with lib.types;
             (attrsOf (nullOr (oneOf [str int bool]))) // {
               description = "settings option";
             };
-          options.admin = mkOption {
-            type = with types; listOf str;
+          options.admin = lib.mkOption {
+            type = with lib.types; listOf str;
             default = [];
             example = ["admin@example.org"];
-            apply = concatStringsSep ":";
+            apply = lib.concatStringsSep ":";
             description = ''
               The bare JID of the gateway administrator. This JID will have more
               privileges than other standard users, for example some administration
               ad-hoc commands will only be available to that JID.
             '';
           };
-          options.ca_file = mkOption {
-            type = types.path;
+          options.ca_file = lib.mkOption {
+            type = lib.types.path;
             default = "/etc/ssl/certs/ca-certificates.crt";
             description = ''
               Specifies which file should be used as the list of trusted CA
               when negotiating a TLS session.
             '';
           };
-          options.db_name = mkOption {
-            type = with types; either path str;
+          options.db_name = lib.mkOption {
+            type = with lib.types; either path str;
             default = "${stateDir}/biboumi.sqlite";
             description = ''
               The name of the database to use.
             '';
             example = "postgresql://user:secret@localhost";
           };
-          options.hostname = mkOption {
-            type = types.str;
+          options.hostname = lib.mkOption {
+            type = lib.types.str;
             example = "biboumi.example.org";
             description = ''
               The hostname served by the XMPP gateway.
@@ -64,24 +63,24 @@ in
               as an external component.
             '';
           };
-          options.identd_port = mkOption {
-            type = types.port;
+          options.identd_port = lib.mkOption {
+            type = lib.types.port;
             default = 113;
             example = 0;
             description = ''
               The TCP port on which to listen for identd queries.
             '';
           };
-          options.log_level = mkOption {
-            type = types.ints.between 0 3;
+          options.log_level = lib.mkOption {
+            type = lib.types.ints.between 0 3;
             default = 1;
             description = ''
               Indicate what type of log messages to write in the logs.
               0 is debug, 1 is info, 2 is warning, 3 is error.
             '';
           };
-          options.password = mkOption {
-            type = with types; nullOr str;
+          options.password = lib.mkOption {
+            type = with lib.types; nullOr str;
             description = ''
               The password used to authenticate the XMPP component to your XMPP server.
               This password must be configured in the XMPP server,
@@ -92,8 +91,8 @@ in
               if you do not want this password to go into the Nix store.
             '';
           };
-          options.persistent_by_default = mkOption {
-            type = types.bool;
+          options.persistent_by_default = lib.mkOption {
+            type = lib.types.bool;
             default = false;
             description = ''
               Whether all rooms will be persistent by default:
@@ -103,25 +102,25 @@ in
               “persistent” configuration option to false in order to override this.
             '';
           };
-          options.policy_directory = mkOption {
-            type = types.path;
+          options.policy_directory = lib.mkOption {
+            type = lib.types.path;
             default = "${pkgs.biboumi}/etc/biboumi";
-            defaultText = literalExpression ''"''${pkgs.biboumi}/etc/biboumi"'';
+            defaultText = lib.literalExpression ''"''${pkgs.biboumi}/etc/biboumi"'';
             description = ''
               A directory that should contain the policy files,
               used to customize Botan’s behaviour
               when negotiating the TLS connections with the IRC servers.
             '';
           };
-          options.port = mkOption {
-            type = types.port;
+          options.port = lib.mkOption {
+            type = lib.types.port;
             default = 5347;
             description = ''
               The TCP port to use to connect to the local XMPP component.
             '';
           };
-          options.realname_customization = mkOption {
-            type = types.bool;
+          options.realname_customization = lib.mkOption {
+            type = lib.types.bool;
             default = true;
             description = ''
               Whether the users will be able to use
@@ -129,8 +128,8 @@ in
               their realname and username.
             '';
           };
-          options.realname_from_jid = mkOption {
-            type = types.bool;
+          options.realname_from_jid = lib.mkOption {
+            type = lib.types.bool;
             default = false;
             description = ''
               Whether the realname and username of each biboumi
@@ -139,8 +138,8 @@ in
               they used to connect to the IRC server.
             '';
           };
-          options.xmpp_server_ip = mkOption {
-            type = types.str;
+          options.xmpp_server_ip = lib.mkOption {
+            type = lib.types.str;
             default = "127.0.0.1";
             description = ''
               The IP address to connect to the XMPP server on.
@@ -152,8 +151,8 @@ in
         };
       };
 
-      credentialsFile = mkOption {
-        type = types.path;
+      credentialsFile = lib.mkOption {
+        type = lib.types.path;
         description = ''
           Path to a configuration file to be merged with the settings.
           Beware not to surround "=" with spaces when setting biboumi's options in this file.
@@ -165,12 +164,12 @@ in
         example = "/run/keys/biboumi.cfg";
       };
 
-      openFirewall = mkEnableOption "opening of the identd port in the firewall";
+      openFirewall = lib.mkEnableOption "opening of the identd port in the firewall";
     };
   };
 
-  config = mkIf cfg.enable {
-    networking.firewall = mkIf (cfg.openFirewall && cfg.settings.identd_port != 0)
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf (cfg.openFirewall && cfg.settings.identd_port != 0)
       { allowedTCPPorts = [ cfg.settings.identd_port ]; };
 
     systemd.services.biboumi = {
@@ -202,7 +201,7 @@ in
         RootDirectory = rootDir;
         RootDirectoryStartOnly = true;
         InaccessiblePaths = [ "-+${rootDir}" ];
-        RuntimeDirectory = [ "biboumi" (removePrefix "/run/" rootDir) ];
+        RuntimeDirectory = [ "biboumi" (lib.removePrefix "/run/" rootDir) ];
         RuntimeDirectoryMode = "700";
         StateDirectory = "biboumi";
         StateDirectoryMode = "700";
@@ -221,8 +220,8 @@ in
         ];
         # The following options are only for optimizing:
         # systemd-analyze security biboumi
-        AmbientCapabilities = [ (optionalString need_CAP_NET_BIND_SERVICE "CAP_NET_BIND_SERVICE") ];
-        CapabilityBoundingSet = [ (optionalString need_CAP_NET_BIND_SERVICE "CAP_NET_BIND_SERVICE") ];
+        AmbientCapabilities = [ (lib.optionalString need_CAP_NET_BIND_SERVICE "CAP_NET_BIND_SERVICE") ];
+        CapabilityBoundingSet = [ (lib.optionalString need_CAP_NET_BIND_SERVICE "CAP_NET_BIND_SERVICE") ];
         # ProtectClock= adds DeviceAllow=char-rtc r
         DeviceAllow = "";
         LockPersonality = true;
@@ -230,7 +229,7 @@ in
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateMounts = true;
-        PrivateNetwork = mkDefault false;
+        PrivateNetwork = lib.mkDefault false;
         PrivateTmp = true;
         # PrivateUsers=true breaks AmbientCapabilities=CAP_NET_BIND_SERVICE
         # See https://bugs.archlinux.org/task/65921
@@ -265,5 +264,5 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ julm ];
+  meta.maintainers = with lib.maintainers; [ julm ];
 }
