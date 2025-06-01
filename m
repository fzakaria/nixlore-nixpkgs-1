From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/sddm: theme => themePackage
Date: Sun, 01 Jun 2025 10:45:41 +0000
Message-ID: <412905.patch.b68ceb4e79cb@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/b68ceb4e79cb37d43ce7b0b923da35bfff31b487
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`themePackage` points sddm's ThemeDir at the theme package and adds its
`sddmBuildInputs` to the greeter, so the theme no longer has to be in
`environment.systemPackages` or `extraPackages`.
---
 .../services/display-managers/sddm.nix        | 27 ++++++++++++++++---
 .../wh/where-is-my-sddm-theme/package.nix     | 10 +++----
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index 11a1089b4598..4e199ec62750 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -12,7 +12,10 @@ let
   cfg = config.services.displayManager.sddm;
   xEnv = config.systemd.services.display-manager.environment;
 
-  sddm = cfg.package.override (old: {
+  sddmWithThemeDeps =
+    if cfg.themePackage == null then cfg.package else cfg.themePackage.sddmPackageWith cfg.package;
+
+  sddm = sddmWithThemeDeps.override (old: {
     extraPackages =
       old.extraPackages or [ ]
       ++ lib.optionals cfg.wayland.enable [ pkgs.qt6.qtwayland ]
@@ -72,10 +75,20 @@ let
     };
 
     Theme = {
-      Current = cfg.theme;
-      ThemeDir = "/run/current-system/sw/share/sddm/themes";
       FacesDir = "/run/current-system/sw/share/sddm/faces";
     }
+    // (
+      if cfg.themePackage == null then
+        {
+          Current = cfg.theme;
+          ThemeDir = "/run/current-system/sw/share/sddm/themes";
+        }
+      else
+        {
+          Current = ".";
+          ThemeDir = cfg.themePackage.sddmThemeDir;
+        }
+    )
     // optionalAttrs (cfg.theme == "breeze") {
       CursorTheme = "breeze_cursors";
       CursorSize = 24;
@@ -264,6 +277,14 @@ in
         '';
       };
 
+      themePackage = mkOption {
+        type = types.nullOr types.package;
+        default = null;
+
+        example = lib.literalExpression "pkgs.sddm-astronaut";
+        description = "The sddm theme package to use.";
+      };
+
       extraPackages = mkOption {
         type = types.listOf types.package;
         default = [ ];
diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
index 16b71ede55c6..a9c1feb942aa 100644
--- a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
+++ b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
@@ -7,12 +7,10 @@
   /*
     An example of how you can override the background on the NixOS logo
 
-      environment.systemPackages = [
-        (pkgs.where-is-my-sddm-theme.withConfig {
-          background = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
-          backgroundMode = "none";
-        })
-      ];
+      services.displayManager.sddm.themePackage = pkgs.where-is-my-sddm-theme.withConfig {
+        background = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
+        backgroundMode = "none";
+      };
   */
 
   # deprecated in favor of `.withConfig`
