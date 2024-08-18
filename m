From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] nixos/xdg.portal.wlr: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:40 +0000
Message-ID: <335603.patch.352763b4406e@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/352763b4406e16453fbc66e30b8b65e8fc9d2cee
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/portals/wlr.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/xdg/portals/wlr.nix b/nixos/modules/config/xdg/portals/wlr.nix
index 954830eff2d3..ed09a31a86d7 100644
--- a/nixos/modules/config/xdg/portals/wlr.nix
+++ b/nixos/modules/config/xdg/portals/wlr.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.xdg.portal.wlr;
   package = pkgs.xdg-desktop-portal-wlr;
@@ -10,11 +7,11 @@ let
 in
 {
   meta = {
-    maintainers = with maintainers; [ minijackson ];
+    maintainers = with lib.maintainers; [ minijackson ];
   };
 
   options.xdg.portal.wlr = {
-    enable = mkEnableOption ''
+    enable = lib.mkEnableOption ''
       desktop portal for wlroots-based desktops.
 
       This will add the `xdg-desktop-portal-wlr` package into
@@ -22,7 +19,7 @@ in
       configuration file
     '';
 
-    settings = mkOption {
+    settings = lib.mkOption {
       description = ''
         Configuration for `xdg-desktop-portal-wlr`.
 
@@ -30,14 +27,14 @@ in
         values.
       '';
 
-      type = types.submodule {
+      type = lib.types.submodule {
         freeformType = settingsFormat.type;
       };
 
       default = { };
 
       # Example taken from the manpage
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           screencast = {
             output_name = "HDMI-A-1";
@@ -52,7 +49,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     xdg.portal = {
       enable = true;
       extraPortals = [ package ];
