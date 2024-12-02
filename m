From: "Petingoso" <petingavasco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludusavi: 0.25.0 -> 0.27.0 Formatted, added new libs and corrected the paths
Date: Mon, 02 Dec 2024 23:56:27 +0000
Message-ID: <361263.patch.4f5750f55b61@nixpkgs.nixlore.dev>
In-Reply-To: <361263@nixpkgs.nixlore.dev>
References: <361263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361263/commits/4f5750f55b61307480e02c5b26ca9a882fd246cc
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 100 ++++++++++++++++-----------
 1 file changed, 58 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 62a6ac58b7b4..d8c191638e16 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -1,38 +1,42 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-, cmake
-, pkg-config
-, makeWrapper
-, bzip2
-, fontconfig
-, freetype
-, libGL
-, libX11
-, libXcursor
-, libXrandr
-, libXi
-, libxkbcommon
-, vulkan-loader
-, wayland
-, zenity
-, libsForQt5
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  cmake,
+  pkg-config,
+  makeWrapper,
+  bzip2,
+  fontconfig,
+  freetype,
+  libGL,
+  libX11,
+  libXcursor,
+  libXrandr,
+  libXi,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  zenity,
+  libsForQt5,
+  glib,
+  atkmm,
+  gtk3,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ludusavi";
-  version = "0.25.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "mtkennerly";
     repo = "ludusavi";
     rev = "v${version}";
-    hash = "sha256-GjecssOc5xVni73uNRQ/GaZmIdM9r09I8GpPK+jwoAY=";
+    hash = "sha256-YMTM0UKDGUiFmwmQXVJe5hccu4A8dhm0OFxTKLUb1jo=";
   };
 
-  cargoHash = "sha256-9QaQjb7bdDl4NWKbV+dfu9BgFU8NO3CZEvKSXujMUtI=";
+  cargoHash = "sha256-1IqjoprKwupwJwXyGtMwB7guG3j98ayWmmigY0fY12s=";
 
   nativeBuildInputs = [
     cmake
@@ -48,24 +52,29 @@ rustPlatform.buildRustPackage rec {
     libXcursor
     libXrandr
     libXi
+    glib
+    atkmm
+    gtk3
   ];
 
-  postInstall = ''
-    install -Dm644 assets/com.github.mtkennerly.ludusavi.metainfo.xml -t \
-      "$out/share/metainfo/"
-    install -Dm644 assets/icon.png \
-      "$out/share/icons/hicolor/64x64/apps/ludusavi.png"
-    install -Dm644 assets/icon.svg \
-      "$out/share/icons/hicolor/scalable/apps/ludusavi.svg"
-    install -Dm644 "assets/ludusavi.desktop" -t "$out/share/applications/"
-    install -Dm644 assets/MaterialIcons-Regular.ttf -t "$out/share/fonts/TTF/"
-    install -Dm644 LICENSE -t "$out/share/licenses/ludusavi/"
-  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd ludusavi \
-      --bash <($out/bin/ludusavi complete bash) \
-      --fish <($out/bin/ludusavi complete fish) \
-      --zsh <($out/bin/ludusavi complete zsh)
-  '';
+  postInstall =
+    ''
+      install -Dm644 assets/flatpak/com.github.mtkennerly.ludusavi.metainfo.xml -t \
+        "$out/share/metainfo/"
+      install -Dm644 assets/icon.png \
+        "$out/share/icons/hicolor/64x64/apps/ludusavi.png"
+      install -Dm644 assets/icon.svg \
+        "$out/share/icons/hicolor/scalable/apps/ludusavi.svg"
+      install -Dm644 "assets/linux/com.mtkennerly.ludusavi.desktop" -t "$out/share/applications/"
+      install -Dm644 assets/MaterialIcons-Regular.ttf -t "$out/share/fonts/TTF/"
+      install -Dm644 LICENSE -t "$out/share/licenses/ludusavi/"
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd ludusavi \
+        --bash <($out/bin/ludusavi complete bash) \
+        --fish <($out/bin/ludusavi complete fish) \
+        --zsh <($out/bin/ludusavi complete zsh)
+    '';
 
   postFixup =
     let
@@ -81,14 +90,21 @@ rustPlatform.buildRustPackage rec {
         libxkbcommon
         vulkan-loader
         wayland
+        glib
+        atkmm
+        gtk3
       ];
     in
     ''
       patchelf --set-rpath "${libPath}" "$out/bin/ludusavi"
-      wrapProgram $out/bin/ludusavi --prefix PATH : ${lib.makeBinPath [ zenity libsForQt5.kdialog ]}
+      wrapProgram $out/bin/ludusavi --prefix PATH : ${
+        lib.makeBinPath [
+          zenity
+          libsForQt5.kdialog
+        ]
+      }
     '';
 
-
   meta = with lib; {
     description = "Backup tool for PC game saves";
     homepage = "https://github.com/mtkennerly/ludusavi";
