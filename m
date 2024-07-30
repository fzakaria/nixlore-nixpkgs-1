From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cinny-desktop: format using nixfmt-rfc-style
Date: Tue, 30 Jul 2024 12:23:45 +0000
Message-ID: <331078.patch.d2f758c52dfb@nixpkgs.nixlore.dev>
In-Reply-To: <331078@nixpkgs.nixlore.dev>
References: <331078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331078/commits/d2f758c52dfbdec1ca51cc8c33901a8cd9bbbad3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-desktop/package.nix | 131 ++++++++++++----------
 1 file changed, 74 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 82a34af864be..2d34b78f5eb3 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -1,21 +1,22 @@
-{ lib
-, stdenv
-, darwin
-, fetchFromGitHub
-, rust
-, rustPlatform
-, cargo-tauri
-, cinny
-, copyDesktopItems
-, wrapGAppsHook3
-, pkg-config
-, openssl
-, dbus
-, glib
-, glib-networking
-, libayatana-appindicator
-, webkitgtk
-, makeDesktopItem
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  rust,
+  rustPlatform,
+  cargo-tauri,
+  cinny,
+  copyDesktopItems,
+  wrapGAppsHook3,
+  pkg-config,
+  openssl,
+  dbus,
+  glib,
+  glib-networking,
+  libayatana-appindicator,
+  webkitgtk,
+  makeDesktopItem,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,37 +35,44 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-bM+V37PJAob/DA2jy2g69zUY99ZyZBzgO6djadbdiJw=";
 
-  postPatch = let
-    cinny' =
-      assert lib.assertMsg (cinny.version == version) "cinny.version (${cinny.version}) != cinny-desktop.version (${version})";
-      cinny.override {
-        conf = {
-          hashRouter.enabled = true;
+  postPatch =
+    let
+      cinny' =
+        assert lib.assertMsg (
+          cinny.version == version
+        ) "cinny.version (${cinny.version}) != cinny-desktop.version (${version})";
+        cinny.override {
+          conf = {
+            hashRouter.enabled = true;
+          };
         };
-      };
-  in ''
-    substituteInPlace tauri.conf.json \
-      --replace '"distDir": "../cinny/dist",' '"distDir": "${cinny'}",'
-    substituteInPlace tauri.conf.json \
-      --replace '"cd cinny && npm run build"' '""'
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
-      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-  '';
+    in
+    ''
+      substituteInPlace tauri.conf.json \
+        --replace '"distDir": "../cinny/dist",' '"distDir": "${cinny'}",'
+      substituteInPlace tauri.conf.json \
+        --replace '"cd cinny && npm run build"' '""'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
+        --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+    '';
 
   postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
     cargo tauri build --bundles app --target "${rust.envVars.rustHostPlatform}"
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -DT icons/128x128@2x.png $out/share/icons/hicolor/256x256@2/apps/cinny.png
-    install -DT icons/128x128.png $out/share/icons/hicolor/128x128/apps/cinny.png
-    install -DT icons/32x32.png $out/share/icons/hicolor/32x32/apps/cinny.png
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/Applications/"
-    cp -r "target/${rust.envVars.rustHostPlatform}/release/bundle/macos/Cinny.app" "$out/Applications/"
-    ln -sf "$out/Applications/Cinny.app/Contents/MacOS/Cinny" "$out/bin/cinny"
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -DT icons/128x128@2x.png $out/share/icons/hicolor/256x256@2/apps/cinny.png
+      install -DT icons/128x128.png $out/share/icons/hicolor/128x128/apps/cinny.png
+      install -DT icons/32x32.png $out/share/icons/hicolor/32x32/apps/cinny.png
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out/Applications/"
+      cp -r "target/${rust.envVars.rustHostPlatform}/release/bundle/macos/Cinny.app" "$out/Applications/"
+      ln -sf "$out/Applications/Cinny.app/Contents/MacOS/Cinny" "$out/bin/cinny"
+    '';
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -73,18 +81,21 @@ rustPlatform.buildRustPackage rec {
     cargo-tauri
   ];
 
-  buildInputs = [
-    openssl
-    dbus
-    glib
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    glib-networking
-    libayatana-appindicator
-    webkitgtk
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.DarwinTools
-    darwin.apple_sdk.frameworks.WebKit
-  ];
+  buildInputs =
+    [
+      openssl
+      dbus
+      glib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      glib-networking
+      libayatana-appindicator
+      webkitgtk
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.DarwinTools
+      darwin.apple_sdk.frameworks.WebKit
+    ];
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
@@ -93,14 +104,20 @@ rustPlatform.buildRustPackage rec {
       icon = "cinny";
       desktopName = "Cinny";
       comment = meta.description;
-      categories = [ "Network" "InstantMessaging" ];
+      categories = [
+        "Network"
+        "InstantMessaging"
+      ];
     })
   ];
 
   meta = {
     description = "Yet another matrix client for desktop";
     homepage = "https://github.com/cinnyapp/cinny-desktop";
-    maintainers = with lib.maintainers; [ qyriad ryand56 ];
+    maintainers = with lib.maintainers; [
+      qyriad
+      ryand56
+    ];
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "cinny";
