From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/48] nixos/services.sabnzbd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:49 +0000
Message-ID: <361257.patch.6c0792df6856@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/6c0792df68565e3a9db9283f910a1df30e60c917
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sabnzbd.nix | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/sabnzbd.nix b/nixos/modules/services/networking/sabnzbd.nix
index 10b3a8cd5976..159e98161332 100644
--- a/nixos/modules/services/networking/sabnzbd.nix
+++ b/nixos/modules/services/networking/sabnzbd.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.sabnzbd;
@@ -15,30 +12,30 @@ in
 
   options = {
     services.sabnzbd = {
-      enable = mkEnableOption "the sabnzbd server";
+      enable = lib.mkEnableOption "the sabnzbd server";
 
-      package = mkPackageOption pkgs "sabnzbd" { };
+      package = lib.mkPackageOption pkgs "sabnzbd" { };
 
-      configFile = mkOption {
-        type = types.path;
+      configFile = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/sabnzbd/sabnzbd.ini";
         description = "Path to config file.";
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "sabnzbd";
-        type = types.str;
+        type = lib.types.str;
         description = "User to run the service as";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "sabnzbd";
         description = "Group to run the service as";
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Open ports in the firewall for the sabnzbd web interface
@@ -50,8 +47,8 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    users.users = mkIf (cfg.user == "sabnzbd") {
+  config = lib.mkIf cfg.enable {
+    users.users = lib.mkIf (cfg.user == "sabnzbd") {
       sabnzbd = {
         uid = config.ids.uids.sabnzbd;
         group = cfg.group;
@@ -59,7 +56,7 @@ in
       };
     };
 
-    users.groups = mkIf (cfg.group == "sabnzbd") {
+    users.groups = lib.mkIf (cfg.group == "sabnzbd") {
       sabnzbd.gid = config.ids.gids.sabnzbd;
     };
 
@@ -77,7 +74,7 @@ in
         };
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ 8080 ];
     };
   };
