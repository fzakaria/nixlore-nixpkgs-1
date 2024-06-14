From: "alina sireneva" <alina@tei.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nekoray: macos support
Date: Fri, 14 Jun 2024 13:44:08 +0000
Message-ID: <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
In-Reply-To: <319825@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825/commits/f206ae9ad2556e34fb7e2afda5ca14e82d8e5f61
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekoray/package.nix | 37 +++++++++++++++++++----------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index 5b648feddb1c..21d26573ab7b 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  overrideSDK,
   fetchFromGitHub,
   libsForQt5,
   cmake,
@@ -69,11 +70,13 @@ let
 
   installGeodata = lib.concatStringsSep "\n" (
     lib.mapAttrsToList (filename: file: ''
-      install -Dm644 ${file} "$out/share/nekoray/${filename}"
+      install -Dm644 ${file} "$install_dir/${filename}"
     '') geodata
   );
+
+  stdenv' = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv'.mkDerivation (finalAttrs: {
   pname = "nekoray";
   version = "3.26";
 
@@ -90,17 +93,19 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.wrapQtAppsHook
     cmake
     ninja
+  ] ++ lib.optionals stdenv.isLinux [
     copyDesktopItems
   ];
 
   buildInputs = [
     libsForQt5.qtbase
     libsForQt5.qttools
-    libsForQt5.qtwayland
-    libsForQt5.qtx11extras
     protobuf
     yaml-cpp
     zxing-cpp
+  ] ++ lib.optionals stdenv.isLinux [
+    libsForQt5.qtwayland
+    libsForQt5.qtx11extras
   ];
 
   # NKR_PACKAGE makes sure the app uses the user's config directory to store it's non-static content
@@ -110,18 +115,26 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 nekoray "$out/share/nekoray/nekoray"
-    mkdir -p "$out/bin"
-    ln -s "$out/share/nekoray/nekoray" "$out/bin"
+    ${if stdenv.isLinux then ''
+      install_dir="$out/share/nekoray"
+
+      install -Dm755 nekoray "$out/share/nekoray/nekoray"
+      mkdir -p "$out/bin"
+      ln -s "$out/share/nekoray/nekoray" "$out/bin"
+      install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
+    '' else ''
+      install_dir="$out/Applications/nekoray.app/Contents/MacOS"
+
+      mkdir -p $out/Applications
+      cp -r nekoray.app $out/Applications
+    ''}
 
     # nekoray looks for other files and cores in the same directory it's located at
-    ln -s ${finalAttrs.passthru.nekoray-core}/bin/nekoray_core "$out/share/nekoray/nekoray_core"
-    ln -s ${finalAttrs.passthru.nekobox-core}/bin/nekobox_core "$out/share/nekoray/nekobox_core"
+    ln -s ${finalAttrs.passthru.nekoray-core}/bin/nekoray_core "$install_dir/nekoray_core"
+    ln -s ${finalAttrs.passthru.nekobox-core}/bin/nekobox_core "$install_dir/nekobox_core"
 
     ${installGeodata}
 
-    install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
-
     runHook postInstall
   '';
 
@@ -157,6 +170,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "nekoray";
     maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
