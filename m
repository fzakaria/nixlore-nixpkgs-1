From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/53] nixos/services.miredo: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:18 +0000
Message-ID: <361256.patch.be5284a56c98@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/be5284a56c98c768bf129abdc90c69aaac9bb0f8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/miredo.nix | 29 +++++++++-----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/miredo.nix b/nixos/modules/services/networking/miredo.nix
index d93142167179..20166b79cd22 100644
--- a/nixos/modules/services/networking/miredo.nix
+++ b/nixos/modules/services/networking/miredo.nix
@@ -4,17 +4,14 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.miredo;
   pidFile = "/run/miredo.pid";
   miredoConf = pkgs.writeText "miredo.conf" ''
     InterfaceName ${cfg.interfaceName}
     ServerAddress ${cfg.serverAddress}
-    ${optionalString (cfg.bindAddress != null) "BindAddress ${cfg.bindAddress}"}
-    ${optionalString (cfg.bindPort != null) "BindPort ${cfg.bindPort}"}
+    ${lib.optionalString (cfg.bindAddress != null) "BindAddress ${cfg.bindAddress}"}
+    ${lib.optionalString (cfg.bindPort != null) "BindPort ${cfg.bindPort}"}
   '';
 in
 {
@@ -25,13 +22,13 @@ in
 
     services.miredo = {
 
-      enable = mkEnableOption "the Miredo IPv6 tunneling service";
+      enable = lib.mkEnableOption "the Miredo IPv6 tunneling service";
 
-      package = mkPackageOption pkgs "miredo" { };
+      package = lib.mkPackageOption pkgs "miredo" { };
 
-      serverAddress = mkOption {
+      serverAddress = lib.mkOption {
         default = "teredo.remlab.net";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           The hostname or primary IPv4 address of the Teredo server.
           This setting is required if Miredo runs as a Teredo client.
@@ -40,26 +37,26 @@ in
         '';
       };
 
-      interfaceName = mkOption {
+      interfaceName = lib.mkOption {
         default = "teredo";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Name of the network tunneling interface.
         '';
       };
 
-      bindAddress = mkOption {
+      bindAddress = lib.mkOption {
         default = null;
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         description = ''
           Depending on the local firewall/NAT rules, you might need to force
           Miredo to use a fixed UDP port and or IPv4 address.
         '';
       };
 
-      bindPort = mkOption {
+      bindPort = lib.mkOption {
         default = null;
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         description = ''
           Depending on the local firewall/NAT rules, you might need to force
           Miredo to use a fixed UDP port and or IPv4 address.
@@ -70,7 +67,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.miredo = {
       wantedBy = [ "multi-user.target" ];
