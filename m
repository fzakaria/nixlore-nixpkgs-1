From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] nixos/services.shairport-sync: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:52 +0000
Message-ID: <361257.patch.1f08f283306d@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/1f08f283306da44490f05c6bc93b060c9312944a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/shairport-sync.nix    | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index aeb5ba6d8160..ded358ef95aa 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.shairport-sync;
@@ -16,8 +13,8 @@ in
 
     services.shairport-sync = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable the shairport-sync daemon.
@@ -29,8 +26,8 @@ in
 
       package = lib.options.mkPackageOption pkgs "shairport-sync" { };
 
-      arguments = mkOption {
-        type = types.str;
+      arguments = lib.mkOption {
+        type = lib.types.str;
         default = "-v -o pa";
         description = ''
           Arguments to pass to the daemon. Defaults to a local pulseaudio
@@ -38,16 +35,16 @@ in
         '';
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to automatically open ports in the firewall.
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "shairport";
         description = ''
           User account name under which to run shairport-sync. The account
@@ -55,8 +52,8 @@ in
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "shairport";
         description = ''
           Group account name under which to run shairport-sync. The account
@@ -71,7 +68,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.shairport-sync.enable {
+  config = lib.mkIf config.services.shairport-sync.enable {
 
     services.avahi.enable = true;
     services.avahi.publish.enable = true;
@@ -84,12 +81,12 @@ in
         createHome = true;
         home = "/var/lib/shairport-sync";
         group = cfg.group;
-        extraGroups = [ "audio" ] ++ optional (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) "pulse";
+        extraGroups = [ "audio" ] ++ lib.optional (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) "pulse";
       };
       groups.${cfg.group} = {};
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ 5000 ];
       allowedUDPPortRanges = [ { from = 6001; to = 6011; } ];
     };
