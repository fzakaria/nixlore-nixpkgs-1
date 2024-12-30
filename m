From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/49] nixos/services.xserver.windowManager.mlvwm: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:54 +0000
Message-ID: <369420.patch.191cac7448c2@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/191cac7448c2198fee1ccc81fec259079c726f59
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/mlvwm.nix        | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/mlvwm.nix b/nixos/modules/services/x11/window-managers/mlvwm.nix
index 5d25478a830a..3035c3f9c068 100644
--- a/nixos/modules/services/x11/window-managers/mlvwm.nix
+++ b/nixos/modules/services/x11/window-managers/mlvwm.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.mlvwm;
 
@@ -14,11 +11,11 @@ in
 {
 
   options.services.xserver.windowManager.mlvwm = {
-    enable = mkEnableOption "Macintosh-like Virtual Window Manager";
+    enable = lib.mkEnableOption "Macintosh-like Virtual Window Manager";
 
-    configFile = mkOption {
+    configFile = lib.mkOption {
       default = null;
-      type = with types; nullOr path;
+      type = with lib.types; nullOr path;
       description = ''
         Path to the mlvwm configuration file.
         If left at the default value, $HOME/.mlvwmrc will be used.
@@ -26,19 +23,19 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.xserver.windowManager.session = [
       {
         name = "mlvwm";
         start = ''
-          ${pkgs.mlvwm}/bin/mlvwm ${optionalString (cfg.configFile != null) "-f /etc/mlvwm/mlvwmrc"} &
+          ${pkgs.mlvwm}/bin/mlvwm ${lib.optionalString (cfg.configFile != null) "-f /etc/mlvwm/mlvwmrc"} &
           waitPID=$!
         '';
       }
     ];
 
-    environment.etc."mlvwm/mlvwmrc" = mkIf (cfg.configFile != null) {
+    environment.etc."mlvwm/mlvwmrc" = lib.mkIf (cfg.configFile != null) {
       source = cfg.configFile;
     };
 
