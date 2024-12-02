From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/48] nixos/services.softether: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:59 +0000
Message-ID: <361257.patch.d99e611a8d62@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/d99e611a8d62132076ce8be807c0698f561d437f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/softether.nix | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index 1844b0a88b0a..2e01bfc289fc 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.softether;
 
@@ -16,25 +13,25 @@ in
 
     services.softether = {
 
-      enable = mkEnableOption "SoftEther VPN services";
+      enable = lib.mkEnableOption "SoftEther VPN services";
 
-      package = mkPackageOption pkgs "softether" { };
+      package = lib.mkPackageOption pkgs "softether" { };
 
-      vpnserver.enable = mkEnableOption "SoftEther VPN Server";
+      vpnserver.enable = lib.mkEnableOption "SoftEther VPN Server";
 
-      vpnbridge.enable = mkEnableOption "SoftEther VPN Bridge";
+      vpnbridge.enable = lib.mkEnableOption "SoftEther VPN Bridge";
 
       vpnclient = {
-        enable = mkEnableOption "SoftEther VPN Client";
-        up = mkOption {
-          type = types.lines;
+        enable = lib.mkEnableOption "SoftEther VPN Client";
+        up = lib.mkOption {
+          type = lib.types.lines;
           default = "";
           description = ''
             Shell commands executed when the Virtual Network Adapter(s) is/are starting.
           '';
         };
-        down = mkOption {
-          type = types.lines;
+        down = lib.mkOption {
+          type = lib.types.lines;
           default = "";
           description = ''
             Shell commands executed when the Virtual Network Adapter(s) is/are shutting down.
@@ -42,8 +39,8 @@ in
         };
       };
 
-      dataDir = mkOption {
-        type = types.path;
+      dataDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/softether";
         description = ''
           Data directory for SoftEther VPN.
@@ -56,9 +53,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable (
+  config = lib.mkIf cfg.enable (
 
-    mkMerge [{
+    lib.mkMerge [{
       environment.systemPackages = [ package ];
 
       systemd.services.softether-init = {
@@ -81,7 +78,7 @@ in
       };
     }
 
-    (mkIf cfg.vpnserver.enable {
+    (lib.mkIf cfg.vpnserver.enable {
       systemd.services.vpnserver = {
         description = "SoftEther VPN Server";
         after = [ "softether-init.service" ];
@@ -102,7 +99,7 @@ in
       };
     })
 
-    (mkIf cfg.vpnbridge.enable {
+    (lib.mkIf cfg.vpnbridge.enable {
       systemd.services.vpnbridge = {
         description = "SoftEther VPN Bridge";
         after = [ "softether-init.service" ];
@@ -123,7 +120,7 @@ in
       };
     })
 
-    (mkIf cfg.vpnclient.enable {
+    (lib.mkIf cfg.vpnclient.enable {
       systemd.services.vpnclient = {
         description = "SoftEther VPN Client";
         after = [ "softether-init.service" ];
