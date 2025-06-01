From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] catppuccin-sddm: migrate to buildSddmThemePackage
Date: Sun, 01 Jun 2025 10:45:38 +0000
Message-ID: <412905.patch.d5bb0276e382@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/d5bb0276e3828f53d29a9cd89f1a0df3cd80c4e8
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-sddm/package.nix | 120 ++++++++++----------
 1 file changed, 57 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
index 798eba7457b8..f6b010bba82e 100644
--- a/pkgs/by-name/ca/catppuccin-sddm/package.nix
+++ b/pkgs/by-name/ca/catppuccin-sddm/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildSddmThemePackage,
   stdenvNoCC,
   fetchFromGitHub,
   bash,
@@ -7,84 +8,77 @@
   catppuccin-whiskers,
   flavor ? "mocha",
   accent ? "mauve",
-  font ? "Noto Sans",
-  fontSize ? "9",
+
+  # deprecated in favor of `.withConfig`
+  font ? null,
+  fontSize ? null,
   background ? null,
-  disableBackground ? false,
-  loginBackground ? false,
-  userIcon ? false,
-  clockEnabled ? true,
+  disableBackground ? null,
+  loginBackground ? null,
+  userIcon ? null,
+  clockEnabled ? null,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
+buildSddmThemePackage (finalAttrs: {
   pname = "catppuccin-sddm";
   version = "1.1.2";
 
-  src = fetchFromGitHub {
-    owner = "catppuccin";
-    repo = "sddm";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7S0DKyb+4lP+5HCPAJRw/KDls2ZO9kksdlwYSz2uQC8=";
-  };
-
-  dontWrapQtApps = true;
-
-  nativeBuildInputs = [
-    just
-    catppuccin-whiskers
-  ];
-
-  postPatch = ''
-    substituteInPlace justfile \
-      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
-  '';
+  src = stdenvNoCC.mkDerivation {
+    pname = "${finalAttrs.pname}-src";
+    inherit (finalAttrs) version;
 
-  buildPhase = ''
-    runHook preBuild
+    src = fetchFromGitHub {
+      owner = "catppuccin";
+      repo = "sddm";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-7S0DKyb+4lP+5HCPAJRw/KDls2ZO9kksdlwYSz2uQC8=";
+    };
 
-    just build
+    nativeBuildInputs = [
+      just
+      catppuccin-whiskers
+    ];
 
-    runHook postBuild
-  '';
+    postPatch = ''
+      substituteInPlace justfile \
+        --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
+    '';
 
-  installPhase = ''
-    runHook preInstall
+    buildPhase = ''
+      runHook preBuild
 
-    mkdir -p "$out/share/sddm/themes/"
-    cp -r themes/catppuccin-${flavor}-${accent} "$out/share/sddm/themes/catppuccin-${flavor}-${accent}"
+      just build
 
-    configFile=$out/share/sddm/themes/catppuccin-${flavor}-${accent}/theme.conf
+      runHook postBuild
+    '';
 
-    substituteInPlace $configFile \
-      --replace-fail 'Font="Noto Sans"' 'Font="${font}"' \
-      --replace-fail 'FontSize=9' 'FontSize=${fontSize}'
+    installPhase = ''
+      runHook preInstall
 
-    ${lib.optionalString (background != null) ''
-      substituteInPlace $configFile \
-        --replace-fail 'Background="backgrounds/wall.png"' 'Background="${background}"'
-    ''}
+      mkdir -p "$out"
+      cp -r themes "$out"
 
-    ${lib.optionalString disableBackground ''
-      substituteInPlace $configFile \
-        --replace-fail 'CustomBackground="true"' 'CustomBackground="false"'
-    ''}
-
-    ${lib.optionalString loginBackground ''
-      substituteInPlace $configFile \
-        --replace-fail 'LoginBackground="false"' 'LoginBackground="true"'
-    ''}
-
-    ${lib.optionalString userIcon ''
-      substituteInPlace $configFile \
-        --replace-fail 'UserIcon="false"' 'UserIcon="true"'
-    ''}
-
-    ${lib.optionalString (!clockEnabled) ''
-      substituteInPlace $configFile \
-        --replace-fail 'ClockEnabled="true"' 'ClockEnabled="false"'
-    ''}
+      runHook postInstall
+    '';
+  };
 
-    runHook postInstall
-  '';
+  srcThemeDir = "themes/catppuccin-${flavor}-${accent}";
+
+  configPath = "theme.conf";
+  configOverrides =
+    let
+      legacyConfig = lib.filterAttrs (_: value: value != null) {
+        Font = font;
+        FontSize = fontSize;
+        Background = background;
+        CustomBackground = lib.mapNullable (disable: !disable) disableBackground;
+        LoginBackground = loginBackground;
+        UserIcon = userIcon;
+        ClockEnabled = clockEnabled;
+      };
+    in
+    lib.warnIf (legacyConfig != { })
+      "catppuccin-sddm: `font`, `fontSize`, `background`, `disableBackground`, `loginBackground`, `userIcon` and `clockEnabled` are deprecated, use `catppuccin-sddm.withConfig { ... }` instead"
+      legacyConfig;
 
   meta = {
     description = "Soothing pastel theme for SDDM";
