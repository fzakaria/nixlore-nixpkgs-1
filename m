From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/50] nixos/services.xserver.desktopManager.surf-display: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:44 +0000
Message-ID: <369419.patch.ee971f5c8f18@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/ee971f5c8f1881e62ae3547407fc86f1777cee8f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/surf-display.nix     | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
index 519388cf11a5..7eb088cce11e 100644
--- a/nixos/modules/services/x11/desktop-managers/surf-display.nix
+++ b/nixos/modules/services/x11/desktop-managers/surf-display.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.desktopManager.surf-display;
 
@@ -51,18 +48,18 @@ in
 {
   options = {
     services.xserver.desktopManager.surf-display = {
-      enable = mkEnableOption "surf-display as a kiosk browser session";
+      enable = lib.mkEnableOption "surf-display as a kiosk browser session";
 
-      defaultWwwUri = mkOption {
-        type = types.str;
+      defaultWwwUri = lib.mkOption {
+        type = lib.types.str;
         default = "${pkgs.surf-display}/share/surf-display/empty-page.html";
-        defaultText = literalExpression ''"''${pkgs.surf-display}/share/surf-display/empty-page.html"'';
+        defaultText = lib.literalExpression ''"''${pkgs.surf-display}/share/surf-display/empty-page.html"'';
         example = "https://www.example.com/";
         description = "Default URI to display.";
       };
 
-      inactivityInterval = mkOption {
-        type = types.int;
+      inactivityInterval = lib.mkOption {
+        type = lib.types.int;
         default = 300;
         example = 0;
         description = ''
@@ -75,16 +72,16 @@ in
         '';
       };
 
-      screensaverSettings = mkOption {
-        type = types.separatedString " ";
+      screensaverSettings = lib.mkOption {
+        type = lib.types.separatedString " ";
         default = "";
         description = ''
           Screensaver settings, see `man 1 xset` for possible options.
         '';
       };
 
-      pointerButtonMap = mkOption {
-        type = types.str;
+      pointerButtonMap = lib.mkOption {
+        type = lib.types.str;
         default = "1 0 0 4 5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0";
         description = ''
           Disable right and middle pointer device click in browser sessions
@@ -93,15 +90,15 @@ in
         '';
       };
 
-      hideIdlePointer = mkOption {
-        type = types.str;
+      hideIdlePointer = lib.mkOption {
+        type = lib.types.str;
         default = "yes";
         example = "no";
         description = "Hide idle mouse pointer.";
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example = ''
           # Enforce fixed resolution for all displays (default: not set):
@@ -124,7 +121,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.displayManager.sessionPackages = [
       pkgs.surf-display
     ];
