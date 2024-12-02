From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/53] nixos/services.pppd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:42:02 +0000
Message-ID: <361256.patch.6279b7c6d8ed@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/6279b7c6d8ed37509514a246dff493d9b14eebdf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pppd.nix | 41 ++++++++++------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index b4ea3e213f88..f5f4509150b0 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.pppd;
 in
@@ -17,41 +14,41 @@ in
 
   options = {
     services.pppd = {
-      enable = mkEnableOption "pppd";
+      enable = lib.mkEnableOption "pppd";
 
-      package = mkPackageOption pkgs "ppp" { };
+      package = lib.mkPackageOption pkgs "ppp" { };
 
-      peers = mkOption {
+      peers = lib.mkOption {
         default = { };
         description = "pppd peers.";
-        type = types.attrsOf (
-          types.submodule (
+        type = lib.types.attrsOf (
+          lib.types.submodule (
             { name, ... }:
             {
               options = {
-                name = mkOption {
-                  type = types.str;
+                name = lib.mkOption {
+                  type = lib.types.str;
                   default = name;
                   example = "dialup";
                   description = "Name of the PPP peer.";
                 };
 
-                enable = mkOption {
-                  type = types.bool;
+                enable = lib.mkOption {
+                  type = lib.types.bool;
                   default = true;
                   example = false;
                   description = "Whether to enable this PPP peer.";
                 };
 
-                autostart = mkOption {
-                  type = types.bool;
+                autostart = lib.mkOption {
+                  type = lib.types.bool;
                   default = true;
                   example = false;
                   description = "Whether the PPP session is automatically started at boot time.";
                 };
 
-                config = mkOption {
-                  type = types.lines;
+                config = lib.mkOption {
+                  type = lib.types.lines;
                   default = "";
                   description = "pppd configuration for this peer, see the pppd(8) man page.";
                 };
@@ -65,7 +62,7 @@ in
 
   config =
     let
-      enabledConfigs = filter (f: f.enable) (attrValues cfg.peers);
+      enabledConfigs = lib.filter (f: f.enable) (lib.attrValues cfg.peers);
 
       mkEtc = peerCfg: {
         name = "ppp/peers/${peerCfg.name}";
@@ -96,7 +93,7 @@ in
               ];
             in
             {
-              ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} nodetach nolog";
+              ExecStart = "${lib.getBin cfg.package}/sbin/pppd call ${peerCfg.name} nodetach nolog";
               Restart = "always";
               RestartSec = 5;
 
@@ -145,15 +142,15 @@ in
               RuntimeDirectory = "pppd";
               RuntimeDirectoryPreserve = true;
             };
-          wantedBy = mkIf peerCfg.autostart [ "multi-user.target" ];
+          wantedBy = lib.mkIf peerCfg.autostart [ "multi-user.target" ];
         };
       };
 
-      etcFiles = listToAttrs (map mkEtc enabledConfigs);
-      systemdConfigs = listToAttrs (map mkSystemd enabledConfigs);
+      etcFiles = lib.listToAttrs (map mkEtc enabledConfigs);
+      systemdConfigs = lib.listToAttrs (map mkSystemd enabledConfigs);
 
     in
-    mkIf cfg.enable {
+    lib.mkIf cfg.enable {
       environment.etc = etcFiles;
       systemd.services = systemdConfigs;
     };
