From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] nixos/xdg.portal.lxqt: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:39 +0000
Message-ID: <335603.patch.f3fff00d96fa@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/f3fff00d96fadd6d2fcb1b59ad20bddad8100da9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/portals/lxqt.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/xdg/portals/lxqt.nix b/nixos/modules/config/xdg/portals/lxqt.nix
index 23a1622308bd..846c9b199437 100644
--- a/nixos/modules/config/xdg/portals/lxqt.nix
+++ b/nixos/modules/config/xdg/portals/lxqt.nix
@@ -1,18 +1,15 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.xdg.portal.lxqt;
 
 in
 {
   meta = {
-    maintainers = teams.lxqt.members;
+    maintainers = lib.teams.lxqt.members;
   };
 
   options.xdg.portal.lxqt = {
-    enable = mkEnableOption ''
+    enable = lib.mkEnableOption ''
       the desktop portal for the LXQt desktop environment.
 
       This will add the `lxqt.xdg-desktop-portal-lxqt`
@@ -20,10 +17,10 @@ in
       {option}`xdg.portal.extraPortals` option
     '';
 
-    styles = mkOption {
-      type = types.listOf types.package;
+    styles = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
       default = [];
-      example = literalExpression ''[
+      example = lib.literalExpression ''[
         pkgs.libsForQt5.qtstyleplugin-kvantum
         pkgs.breeze-qt5
         pkgs.qtcurve
@@ -36,7 +33,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     xdg.portal = {
       enable = true;
       extraPortals = [
