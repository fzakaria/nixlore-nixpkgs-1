From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/49] nixos/services.xserver.windowManager.herbstluftwm: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:48 +0000
Message-ID: <369420.patch.a43e142b7893@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/a43e142b7893d4178c10910a5397f2afcc77db71
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/window-managers/herbstluftwm.nix        | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index b216aa49d7a3..9571e2489ca0 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.herbstluftwm;
 in
@@ -14,13 +11,13 @@ in
 {
   options = {
     services.xserver.windowManager.herbstluftwm = {
-      enable = mkEnableOption "herbstluftwm";
+      enable = lib.mkEnableOption "herbstluftwm";
 
-      package = mkPackageOption pkgs "herbstluftwm" { };
+      package = lib.mkPackageOption pkgs "herbstluftwm" { };
 
-      configFile = mkOption {
+      configFile = lib.mkOption {
         default = null;
-        type = with types; nullOr path;
+        type = with lib.types; nullOr path;
         description = ''
           Path to the herbstluftwm configuration file.  If left at the
           default value, $XDG_CONFIG_HOME/herbstluftwm/autostart will
@@ -30,12 +27,12 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "herbstluftwm";
       start =
         let
-          configFileClause = optionalString (cfg.configFile != null) ''-c "${cfg.configFile}"'';
+          configFileClause = lib.optionalString (cfg.configFile != null) ''-c "${cfg.configFile}"'';
         in
         ''
           ${cfg.package}/bin/herbstluftwm ${configFileClause} &
