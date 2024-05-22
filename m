From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] siyuan: add darwin support
Date: Wed, 22 May 2024 10:37:02 +0000
Message-ID: <313638.patch.90298f7b355f@nixpkgs.nixlore.dev>
In-Reply-To: <313638@nixpkgs.nixlore.dev>
References: <313638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313638/commits/90298f7b355f8e675c8593d53ce52057adb14701
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siyuan/package.nix | 43 ++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 549d20e288c5..4990ed64b18a 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -19,6 +19,8 @@ let
   platformIds = {
     "x86_64-linux" = "linux";
     "aarch64-linux" = "linux-arm64";
+    "x86_64-darwin" = "darwin";
+    "aarch64-darwin" = "darwin-arm64";
   };
 
   platformId = platformIds.${stdenv.system} or (throw "Unsupported platform: ${stdenv.system}");
@@ -79,8 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pnpm.configHook
     makeWrapper
-    copyDesktopItems
-  ];
+  ] ++ lib.optionals stdenv.isLinux [ copyDesktopItems ];
 
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs)
@@ -96,6 +97,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
+  # disable code signing on Darwin
+  env.CSC_IDENTITY_AUTO_DISCOVERY = lib.optionalString stdenv.isDarwin "false";
+
   postConfigure = ''
     # remove prebuilt pandoc archives
     rm -r pandoc
@@ -110,10 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     pnpm build
 
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
     npm exec electron-builder -- \
         --dir \
         --config electron-builder-${platformId}.yml \
-        -c.electronDist=${electron.dist} \
+        -c.electronDist=electron-dist \
         -c.electronVersion=${electron.version}
 
     runHook postBuild
@@ -122,17 +129,25 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/siyuan
-    cp -r build/*-unpacked/{locales,resources{,.pak}} $out/share/siyuan
-
-    makeWrapper ${lib.getExe electron} $out/bin/siyuan \
-        --chdir $out/share/siyuan/resources \
-        --add-flags $out/share/siyuan/resources/app \
-        --set ELECTRON_FORCE_IS_PACKAGED 1 \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}" \
-        --inherit-argv0
-
-    install -Dm644 src/assets/icon.svg $out/share/icons/hicolor/scalable/apps/siyuan.svg
+    ${lib.optionalString stdenv.isLinux ''
+      mkdir -p $out/share/siyuan
+      cp -r build/*-unpacked/{locales,resources{,.pak}} $out/share/siyuan
+
+      makeWrapper ${lib.getExe electron} $out/bin/siyuan \
+          --chdir $out/share/siyuan/resources \
+          --add-flags $out/share/siyuan/resources/app \
+          --set ELECTRON_FORCE_IS_PACKAGED 1 \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}" \
+          --inherit-argv0
+
+      install -Dm644 src/assets/icon.svg $out/share/icons/hicolor/scalable/apps/siyuan.svg
+    ''}
+
+    ${lib.optionalString stdenv.isDarwin ''
+      mkdir -p $out/Applications
+      cp -r build/mac*/SiYuan.app $out/Applications
+      makeWrapper $out/Applications/SiYuan.app/Contents/MacOS/SiYuan $out/bin/siyuan
+    ''}
 
     runHook postInstall
   '';
