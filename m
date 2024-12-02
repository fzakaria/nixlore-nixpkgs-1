From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/53] nixos/ervices.miniupnpd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:17 +0000
Message-ID: <361256.patch.db0165f544a6@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/db0165f544a61e55d400966ab5ea343aeba48542
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/miniupnpd.nix | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index ccbddbf3d5a1..5debffb01b8c 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.miniupnpd;
   configFile = pkgs.writeText "miniupnpd.conf" ''
@@ -14,7 +11,7 @@ let
     enable_natpmp=${if cfg.natpmp then "yes" else "no"}
     enable_upnp=${if cfg.upnp then "yes" else "no"}
 
-    ${concatMapStrings (range: ''
+    ${lib.concatMapStrings (range: ''
       listening_ip=${range}
     '') cfg.internalIPs}
 
@@ -34,17 +31,17 @@ in
 {
   options = {
     services.miniupnpd = {
-      enable = mkEnableOption "MiniUPnP daemon";
+      enable = lib.mkEnableOption "MiniUPnP daemon";
 
-      externalInterface = mkOption {
-        type = types.str;
+      externalInterface = lib.mkOption {
+        type = lib.types.str;
         description = ''
           Name of the external interface.
         '';
       };
 
-      internalIPs = mkOption {
-        type = types.listOf types.str;
+      internalIPs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         example = [
           "192.168.1.1/24"
           "enp1s0"
@@ -54,18 +51,18 @@ in
         '';
       };
 
-      natpmp = mkEnableOption "NAT-PMP support";
+      natpmp = lib.mkEnableOption "NAT-PMP support";
 
-      upnp = mkOption {
+      upnp = lib.mkOption {
         default = true;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to enable UPNP support.
         '';
       };
 
-      appendConfig = mkOption {
-        type = types.lines;
+      appendConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Configuration lines appended to the MiniUPnP config.
@@ -74,7 +71,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     networking.firewall.extraCommands = lib.mkIf (firewallScripts != [ ]) (
       builtins.concatStringsSep "\n" (
         map (fw: ''
