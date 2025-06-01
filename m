From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixos/sddm: remove theme option
Date: Sun, 01 Jun 2025 10:45:43 +0000
Message-ID: <412905.patch.6b4932f3d86a@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/6b4932f3d86a35f1991e26e6b19759ea035e4b4e
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Themes are now set with `themePackage`, which defaults to the bundled
maui theme, as `theme` did implicitly. See the 26.11 release notes.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  4 ++
 .../services/display-managers/sddm.nix        | 59 ++++++++++---------
 2 files changed, 36 insertions(+), 27 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 93116a7f4c20..2e5dac06d84f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -243,6 +243,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.displayManager.sddm.theme` has been removed in favor of [`services.displayManager.sddm.themePackage`](#opt-services.displayManager.sddm.themePackage), which takes a theme package built with [`buildSddmThemePackage`](https://nixos.org/manual/nixpkgs/unstable/#sec-sddm-buildSddmThemePackage):
+  - Its theme package is added to the greeter automatically, so it no longer needs to be listed in `services.displayManager.sddm.extraPackages` or `environment.systemPackages`.
+  - Theme settings are now changed with `<pkg>.withConfig { ... }`; the previous package arguments are deprecated.
+
 - `easytier` has been updated to 2.7.0 and is stricter about its configuration:
 
   - [`services.easytier.instances.<name>.configServer`](#opt-services.easytier.instances._name_.configServer)
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index 5b148bb8a142..344626765b31 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -12,8 +12,7 @@ let
   cfg = config.services.displayManager.sddm;
   xEnv = config.systemd.services.display-manager.environment;
 
-  sddmWithThemeDeps =
-    if cfg.themePackage == null then cfg.package else cfg.themePackage.sddmPackageWith cfg.package;
+  sddmWithThemeDeps = cfg.themePackage.sddmPackageWith cfg.package;
 
   sddm = sddmWithThemeDeps.override (old: {
     extraPackages =
@@ -76,19 +75,9 @@ let
 
     Theme = {
       FacesDir = "/run/current-system/sw/share/sddm/faces";
-    }
-    // (
-      if cfg.themePackage == null then
-        {
-          Current = cfg.theme;
-          ThemeDir = "/run/current-system/sw/share/sddm/themes";
-        }
-      else
-        {
-          Current = ".";
-          ThemeDir = cfg.themePackage.sddmThemeDir;
-        }
-    );
+      Current = ".";
+      ThemeDir = cfg.themePackage.sddmThemeDir;
+    };
 
     Users = {
       MaximumUid = config.ids.uids.nixbld;
@@ -213,6 +202,25 @@ in
       "sddm"
       "themes"
     ] "Set the option `services.displayManager.sddm.package' instead.")
+    (mkRemovedOptionModule
+      [
+        "services"
+        "displayManager"
+        "sddm"
+        "theme"
+      ]
+      ''
+        Use `services.displayManager.sddm.themePackage` instead.
+
+        Its theme dependencies are added to the greeter automatically, so they no longer
+        need to be listed in `services.displayManager.sddm.extraPackages`.
+
+        To change a theme's settings, use `themePackage.withConfig { ... }`.
+        It overrides values in the `[General]` section of the theme's config.
+
+        New themes can be packaged with `pkgs.buildSddmThemePackage`.
+      ''
+    )
     (mkRenamedOptionModule
       [ "services" "displayManager" "sddm" "autoLogin" "enable" ]
       [ "services" "displayManager" "autoLogin" "enable" ]
@@ -264,21 +272,18 @@ in
         '';
       };
 
-      theme = mkOption {
-        type = types.str;
-        default = "";
-        example = lib.literalExpression "\"\${pkgs.where-is-my-sddm-theme.override { variants = [ \"qt5\" ]; }}/share/sddm/themes/where_is_my_sddm_theme_qt5\"";
-        description = ''
-          Greeter theme to use.
-        '';
-      };
-
       themePackage = mkOption {
-        type = types.nullOr types.package;
-        default = null;
+        type = types.package;
+        default = cfg.package.themes.maui;
+        defaultText = lib.literalExpression "config.services.displayManager.sddm.package.themes.maui";
 
         example = lib.literalExpression "pkgs.sddm-astronaut";
-        description = "The sddm theme package to use.";
+        description = ''
+          The sddm theme package to use.
+
+          The themes bundled with sddm are available as:
+          `config.services.displayManager.sddm.package.themes.<name>`: [`elarun`, `maldives`, `maui`, `maya`]
+        '';
       };
 
       extraPackages = mkOption {
