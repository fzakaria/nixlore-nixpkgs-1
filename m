From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/56] nixos/services.wgautomesh: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:50 +0000
Message-ID: <337780.patch.462823c56d1e@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/462823c56d1eb4a3838835913c8d061c9fe990db
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wgautomesh.nix        | 79 +++++++++----------
 1 file changed, 39 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
index 4eb0d3ba418d..19b0e8b0d73b 100644
--- a/nixos/modules/services/networking/wgautomesh.nix
+++ b/nixos/modules/services/networking/wgautomesh.nix
@@ -4,7 +4,6 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.services.wgautomesh;
   settingsFormat = pkgs.formats.toml { };
@@ -12,8 +11,8 @@ let
     # Have to remove nulls manually as TOML generator will not just skip key
     # if value is null
     settingsFormat.generate "wgautomesh-config.toml" (
-      filterAttrs (k: v: v != null) (
-        mapAttrs (k: v: if k == "peers" then map (e: filterAttrs (k: v: v != null) e) v else v) cfg.settings
+      lib.filterAttrs (k: v: v != null) (
+        lib.mapAttrs (k: v: if k == "peers" then map (e: lib.filterAttrs (k: v: v != null) e) v else v) cfg.settings
       )
     );
   runtimeConfigFile =
@@ -21,9 +20,9 @@ let
 in
 {
   options.services.wgautomesh = {
-    enable = mkEnableOption "the wgautomesh daemon";
-    logLevel = mkOption {
-      type = types.enum [
+    enable = lib.mkEnableOption "the wgautomesh daemon";
+    logLevel = lib.mkOption {
+      type = lib.types.enum [
         "trace"
         "debug"
         "info"
@@ -33,13 +32,13 @@ in
       default = "info";
       description = "wgautomesh log level.";
     };
-    enableGossipEncryption = mkOption {
-      type = types.bool;
+    enableGossipEncryption = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = "Enable encryption of gossip traffic.";
     };
-    gossipSecretFile = mkOption {
-      type = types.path;
+    gossipSecretFile = lib.mkOption {
+      type = lib.types.path;
       description = ''
         File containing the gossip secret, a shared secret key to use for gossip
         encryption.  Required if `enableGossipEncryption` is set.  This file
@@ -47,23 +46,23 @@ in
         secret, use a command such as `openssl rand -base64 32`.
       '';
     };
-    enablePersistence = mkOption {
-      type = types.bool;
+    enablePersistence = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = "Enable persistence of Wireguard peer info between restarts.";
     };
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = "Automatically open gossip port in firewall (recommended).";
     };
-    settings = mkOption {
-      type = types.submodule {
+    settings = lib.mkOption {
+      type = lib.types.submodule {
         freeformType = settingsFormat.type;
         options = {
 
-          interface = mkOption {
-            type = types.str;
+          interface = lib.mkOption {
+            type = lib.types.str;
             description = ''
               Wireguard interface to manage (it is NOT created by wgautomesh, you
               should use another NixOS option to create it such as
@@ -71,45 +70,45 @@ in
             '';
             example = "wg0";
           };
-          gossip_port = mkOption {
-            type = types.port;
+          gossip_port = lib.mkOption {
+            type = lib.types.port;
             description = ''
               wgautomesh gossip port, this MUST be the same number on all nodes in
               the wgautomesh network.
             '';
             default = 1666;
           };
-          lan_discovery = mkOption {
-            type = types.bool;
+          lan_discovery = lib.mkOption {
+            type = lib.types.bool;
             default = true;
             description = "Enable discovery of peers on the same LAN using UDP broadcast.";
           };
-          upnp_forward_external_port = mkOption {
-            type = types.nullOr types.port;
+          upnp_forward_external_port = lib.mkOption {
+            type = lib.types.nullOr lib.types.port;
             default = null;
             description = ''
               Public port number to try to redirect to this machine's Wireguard
               daemon using UPnP IGD.
             '';
           };
-          peers = mkOption {
-            type = types.listOf (
-              types.submodule {
+          peers = lib.mkOption {
+            type = lib.types.listOf (
+              lib.types.submodule {
                 options = {
-                  pubkey = mkOption {
-                    type = types.str;
+                  pubkey = lib.mkOption {
+                    type = lib.types.str;
                     description = "Wireguard public key of this peer.";
                   };
-                  address = mkOption {
-                    type = types.str;
+                  address = lib.mkOption {
+                    type = lib.types.str;
                     description = ''
                       Wireguard address of this peer (a single IP address, multiple
                       addresses or address ranges are not supported).
                     '';
                     example = "10.0.0.42";
                   };
-                  endpoint = mkOption {
-                    type = types.nullOr types.str;
+                  endpoint = lib.mkOption {
+                    type = lib.types.nullOr lib.types.str;
                     description = ''
                       Bootstrap endpoint for connecting to this Wireguard peer if no
                       other address is known or none are working.
@@ -131,10 +130,10 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.wgautomesh.settings = {
-      gossip_secret_file = mkIf cfg.enableGossipEncryption "$CREDENTIALS_DIRECTORY/gossip_secret";
-      persist_file = mkIf cfg.enablePersistence "/var/lib/wgautomesh/state";
+      gossip_secret_file = lib.mkIf cfg.enableGossipEncryption "$CREDENTIALS_DIRECTORY/gossip_secret";
+      persist_file = lib.mkIf cfg.enablePersistence "/var/lib/wgautomesh/state";
     };
 
     systemd.services.wgautomesh = {
@@ -146,12 +145,12 @@ in
       serviceConfig = {
         Type = "simple";
 
-        ExecStart = "${getExe pkgs.wgautomesh} ${runtimeConfigFile}";
+        ExecStart = "${lib.getExe pkgs.wgautomesh} ${runtimeConfigFile}";
         Restart = "always";
         RestartSec = "30";
-        LoadCredential = mkIf cfg.enableGossipEncryption [ "gossip_secret:${cfg.gossipSecretFile}" ];
+        LoadCredential = lib.mkIf cfg.enableGossipEncryption [ "gossip_secret:${cfg.gossipSecretFile}" ];
 
-        ExecStartPre = mkIf cfg.enableGossipEncryption [
+        ExecStartPre = lib.mkIf cfg.enableGossipEncryption [
           ''
             ${pkgs.envsubst}/bin/envsubst \
                           -i ${configFile} \
@@ -167,6 +166,6 @@ in
       };
       wantedBy = [ "multi-user.target" ];
     };
-    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.settings.gossip_port ];
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.gossip_port ];
   };
 }
