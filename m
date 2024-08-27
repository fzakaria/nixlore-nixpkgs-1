From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/53] nixos/services.mainsail: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:09 +0000
Message-ID: <337799.patch.6cf43c75d7b6@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/6cf43c75d7b6be6a1f034d38ee206c30e28e21a0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mainsail.nix | 21 ++++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/mainsail.nix b/nixos/modules/services/web-apps/mainsail.nix
index cfe4c5250b55..71fd8a0b8876 100644
--- a/nixos/modules/services/web-apps/mainsail.nix
+++ b/nixos/modules/services/web-apps/mainsail.nix
@@ -1,26 +1,25 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.mainsail;
   moonraker = config.services.moonraker;
 in
 {
   options.services.mainsail = {
-    enable = mkEnableOption "a modern and responsive user interface for Klipper";
+    enable = lib.mkEnableOption "a modern and responsive user interface for Klipper";
 
-    package = mkPackageOption pkgs "mainsail" { };
+    package = lib.mkPackageOption pkgs "mainsail" { };
 
-    hostName = mkOption {
-      type = types.str;
+    hostName = lib.mkOption {
+      type = lib.types.str;
       default = "localhost";
       description = "Hostname to serve mainsail on";
     };
 
-    nginx = mkOption {
-      type = types.submodule
+    nginx = lib.mkOption {
+      type = lib.types.submodule
         (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           serverAliases = [ "mainsail.''${config.networking.domain}" ];
         }
@@ -29,14 +28,14 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.nginx = {
       enable = true;
       upstreams.mainsail-apiserver.servers."${moonraker.address}:${toString moonraker.port}" = { };
-      virtualHosts."${cfg.hostName}" = mkMerge [
+      virtualHosts."${cfg.hostName}" = lib.mkMerge [
         cfg.nginx
         {
-          root = mkForce "${cfg.package}/share/mainsail";
+          root = lib.mkForce "${cfg.package}/share/mainsail";
           locations = {
             "/" = {
               index = "index.html";
