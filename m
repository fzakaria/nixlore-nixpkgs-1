From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/50] nixos/services.xserver.windowManager.dwm: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:19 +0000
Message-ID: <369419.patch.01cb6f9822ad@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/01cb6f9822ad4c24bc380ff364651d6a2810ccea
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/dwm.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
index c81a834a0679..1ee79a94016d 100644
--- a/nixos/modules/services/x11/window-managers/dwm.nix
+++ b/nixos/modules/services/x11/window-managers/dwm.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.xserver.windowManager.dwm;
@@ -14,8 +11,8 @@ in
 
   options = {
     services.xserver.windowManager.dwm = {
-      enable = mkEnableOption "dwm";
-      package = mkPackageOption pkgs "dwm" {
+      enable = lib.mkEnableOption "dwm";
+      package = lib.mkPackageOption pkgs "dwm" {
         example = ''
           pkgs.dwm.overrideAttrs (oldAttrs: rec {
             patches = [
@@ -33,9 +30,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    services.xserver.windowManager.session = singleton
+    services.xserver.windowManager.session = lib.singleton
       { name = "dwm";
         start =
           ''
