From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/47] nixos/services.audiobookshelf: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:20 +0000
Message-ID: <369234.patch.68409537115f@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/68409537115f677c7c7f5573ffd5064d4a326dcb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/audiobookshelf.nix      | 41 +++++++++----------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
index d72bdd95ad60..69c2ed9fa331 100644
--- a/nixos/modules/services/web-apps/audiobookshelf.nix
+++ b/nixos/modules/services/web-apps/audiobookshelf.nix
@@ -4,59 +4,56 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.audiobookshelf;
 in
 {
   options = {
     services.audiobookshelf = {
-      enable = mkEnableOption "Audiobookshelf, self-hosted audiobook and podcast server";
+      enable = lib.mkEnableOption "Audiobookshelf, self-hosted audiobook and podcast server";
 
-      package = mkPackageOption pkgs "audiobookshelf" { };
+      package = lib.mkPackageOption pkgs "audiobookshelf" { };
 
-      dataDir = mkOption {
+      dataDir = lib.mkOption {
         description = "Path to Audiobookshelf config and metadata inside of /var/lib.";
         default = "audiobookshelf";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      host = mkOption {
+      host = lib.mkOption {
         description = "The host Audiobookshelf binds to.";
         default = "127.0.0.1";
         example = "0.0.0.0";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         description = "The TCP port Audiobookshelf will listen on.";
         default = 8000;
-        type = types.port;
+        type = lib.types.port;
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         description = "User account under which Audiobookshelf runs.";
         default = "audiobookshelf";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         description = "Group under which Audiobookshelf runs.";
         default = "audiobookshelf";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      openFirewall = mkOption {
+      openFirewall = lib.mkOption {
         description = "Open ports in the firewall for the Audiobookshelf web interface.";
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.audiobookshelf = {
       description = "Audiobookshelf is a self-hosted audiobook and podcast server";
 
@@ -74,7 +71,7 @@ in
       };
     };
 
-    users.users = mkIf (cfg.user == "audiobookshelf") {
+    users.users = lib.mkIf (cfg.user == "audiobookshelf") {
       audiobookshelf = {
         isSystemUser = true;
         group = cfg.group;
@@ -82,14 +79,14 @@ in
       };
     };
 
-    users.groups = mkIf (cfg.group == "audiobookshelf") {
+    users.groups = lib.mkIf (cfg.group == "audiobookshelf") {
       audiobookshelf = { };
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
   };
 
-  meta.maintainers = with maintainers; [ wietsedv ];
+  meta.maintainers = with lib.maintainers; [ wietsedv ];
 }
