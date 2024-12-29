From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] nixos/services.fluidd: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:33 +0000
Message-ID: <369234.patch.d8546613cfab@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/d8546613cfaba3fd048e277d63559ab34660f981
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluidd.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluidd.nix b/nixos/modules/services/web-apps/fluidd.nix
index f30127dd17ad..5b0f4b74c152 100644
--- a/nixos/modules/services/web-apps/fluidd.nix
+++ b/nixos/modules/services/web-apps/fluidd.nix
@@ -1,26 +1,25 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.fluidd;
   moonraker = config.services.moonraker;
 in
 {
   options.services.fluidd = {
-    enable = mkEnableOption "Fluidd, a Klipper web interface for managing your 3d printer";
+    enable = lib.mkEnableOption "Fluidd, a Klipper web interface for managing your 3d printer";
 
-    package = mkPackageOption pkgs "fluidd" { };
+    package = lib.mkPackageOption pkgs "fluidd" { };
 
-    hostName = mkOption {
-      type = types.str;
+    hostName = lib.mkOption {
+      type = lib.types.str;
       default = "localhost";
       description = "Hostname to serve fluidd on";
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
           serverAliases = [ "fluidd.''${config.networking.domain}" ];
         }
@@ -29,14 +28,14 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.nginx = {
       enable = true;
       upstreams.fluidd-apiserver.servers."${moonraker.address}:${toString moonraker.port}" = { };
-      virtualHosts."${cfg.hostName}" = mkMerge [
+      virtualHosts."${cfg.hostName}" = lib.mkMerge [
         cfg.nginx
         {
-          root = mkForce "${cfg.package}/share/fluidd/htdocs";
+          root = lib.mkForce "${cfg.package}/share/fluidd/htdocs";
           locations = {
             "/" = {
               index = "index.html";
