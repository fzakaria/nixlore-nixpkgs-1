From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] elegant-sddm: migrate to buildSddmThemePackage
Date: Sun, 01 Jun 2025 10:45:36 +0000
Message-ID: <412905.patch.c5c130bfa5d1@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/c5c130bfa5d1853c7436f83e1aafc74ee72380c2
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elegant-sddm/package.nix | 35 ++++++++----------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/el/elegant-sddm/package.nix b/pkgs/by-name/el/elegant-sddm/package.nix
index 2698963acff5..41062945e27a 100644
--- a/pkgs/by-name/el/elegant-sddm/package.nix
+++ b/pkgs/by-name/el/elegant-sddm/package.nix
@@ -1,20 +1,14 @@
 {
   lib,
-  formats,
-  stdenvNoCC,
+  buildSddmThemePackage,
   fetchFromGitHub,
   kdePackages,
 
-  # Override themeConfig.General.background for custom backgrounds
-  # https://wiki.nixos.org/wiki/SDDM_Themes
+  # deprecated in favor of `.withConfig`
   themeConfig ? null,
 }:
 
-let
-  user-cfg = (formats.ini { }).generate "theme.conf.user" themeConfig;
-in
-
-stdenvNoCC.mkDerivation {
+buildSddmThemePackage {
   pname = "elegant-sddm";
   version = "0-unstable-2024-03-30";
 
@@ -25,24 +19,17 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-l4gv1PEVWpLmzNt1c+dHTHtM5WlEsXdDgW3q8U3FMUQ=";
   };
 
-  dontWrapQtApps = true;
-  propagatedBuildInputs = [
-    # avoid .dev outputs propagation
-    kdePackages.qt5compat.out
+  sddmBuildInputs = with kdePackages; [
+    qt5compat
   ];
 
-  installPhase = ''
-    runHook preInstall
+  srcThemeDir = "Elegant";
 
-    mkdir -p "$out/share/sddm/themes"
-    cp -r Elegant/ "$out/share/sddm/themes/Elegant"
-  ''
-  + (lib.optionalString (lib.isAttrs themeConfig) ''
-    ln -sf ${user-cfg} $out/share/sddm/themes/Elegant/theme.conf.user
-  '')
-  + ''
-    runHook postInstall
-  '';
+  configPath = "theme.conf";
+  configOverrides =
+    lib.warnIf (themeConfig != null)
+      "elegant-sddm: `themeConfig` is deprecated, use `elegant-sddm.withConfig { ... }` instead"
+      (themeConfig.General or { });
 
   meta = {
     description = "Sleek and stylish SDDM theme crafted in QML for Qt6";
