From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] where-is-my-sddm-theme: migrate to buildSddmThemePackage, drop qt5 variant
Date: Sun, 01 Jun 2025 10:45:35 +0000
Message-ID: <412905.patch.e1d23e0d730d@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/e1d23e0d730dc7fde5650da72e3c520cca72d6dc
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wh/where-is-my-sddm-theme/package.nix     | 109 +++++++-----------
 1 file changed, 41 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
index 2b70a7d70336..16b71ede55c6 100644
--- a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
+++ b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
@@ -1,83 +1,56 @@
 {
   lib,
-  formats,
-  stdenvNoCC,
+  buildSddmThemePackage,
   fetchFromGitHub,
   qt6,
-  libsForQt5,
-  variants ? [ "qt6" ],
+  flavor ? "default",
   /*
     An example of how you can override the background on the NixOS logo
 
       environment.systemPackages = [
-        (pkgs.where-is-my-sddm-theme.override {
-          themeConfig.General = {
-            background = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
-            backgroundMode = "none";
-          };
+        (pkgs.where-is-my-sddm-theme.withConfig {
+          background = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
+          backgroundMode = "none";
         })
       ];
   */
+
+  # deprecated in favor of `.withConfig`
   themeConfig ? null,
+  variants ? null,
 }:
-
-let
-  user-cfg = (formats.ini { }).generate "theme.conf.user" themeConfig;
-  validVariants = [
-    "qt5"
-    "qt6"
+buildSddmThemePackage (finalAttrs: {
+  pname = "where-is-my-sddm-theme";
+  version = "1.12.0";
+
+  src = fetchFromGitHub {
+    owner = "stepanzubkov";
+    repo = "where-is-my-sddm-theme";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+R0PX84SL2qH8rZMfk3tqkhGWPR6DpY1LgX9bifNYCg=";
+  };
+
+  sddmBuildInputs = with qt6; [
+    qt5compat
+    qtsvg
   ];
-in
-
-lib.checkListOfEnum "where-is-my-sddm-theme: variant" validVariants variants
-
-  stdenvNoCC.mkDerivation
-  (finalAttrs: {
-    pname = "where-is-my-sddm-theme";
-    version = "1.12.0";
-
-    src = fetchFromGitHub {
-      owner = "stepanzubkov";
-      repo = "where-is-my-sddm-theme";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-+R0PX84SL2qH8rZMfk3tqkhGWPR6DpY1LgX9bifNYCg=";
-    };
-
-    dontWrapQtApps = true;
-
-    propagatedBuildInputs =
-      # avoid .dev outputs propagation
-      lib.optionals (lib.elem "qt5" variants) [ libsForQt5.qtgraphicaleffects.out ]
-      ++ lib.optionals (lib.elem "qt6" variants) [
-        qt6.qt5compat.out
-        qt6.qtsvg.out
-      ];
-
-    installPhase = ''
-      mkdir -p $out/share/sddm/themes/
-    ''
-    + lib.optionalString (lib.elem "qt6" variants) (
-      ''
-        cp -r where_is_my_sddm_theme/ $out/share/sddm/themes/
-      ''
-      + lib.optionalString (lib.isAttrs themeConfig) ''
-        ln -sf ${user-cfg} $out/share/sddm/themes/where_is_my_sddm_theme/theme.conf.user
-      ''
-    )
-    + lib.optionalString (lib.elem "qt5" variants) (
-      ''
-        cp -r where_is_my_sddm_theme_qt5/ $out/share/sddm/themes/
-      ''
-      + lib.optionalString (lib.isAttrs themeConfig) ''
-        ln -sf ${user-cfg} $out/share/sddm/themes/where_is_my_sddm_theme_qt5/theme.conf.user
-      ''
-    );
 
-    meta = {
-      description = "Most minimalistic SDDM theme among all themes";
-      homepage = "https://github.com/stepanzubkov/where-is-my-sddm-theme";
-      license = lib.licenses.mit;
-      platforms = lib.platforms.linux;
-      maintainers = with lib.maintainers; [ name-snrl ];
-    };
-  })
+  srcThemeDir =
+    lib.warnIf (variants != null)
+      "where-is-my-sddm-theme: `variants` is deprecated and ignored, only the Qt 6 variant is packaged"
+      "where_is_my_sddm_theme";
+
+  configPath = if flavor == "default" then "theme.conf" else "example_configs/${flavor}.conf";
+  configOverrides =
+    lib.warnIf (themeConfig != null)
+      "where-is-my-sddm-theme: `themeConfig` is deprecated, use `where-is-my-sddm-theme.withConfig { ... }` instead"
+      (themeConfig.General or { });
+
+  meta = {
+    description = "Most minimalistic SDDM theme among all themes";
+    homepage = "https://github.com/stepanzubkov/where-is-my-sddm-theme";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ name-snrl ];
+  };
+})
