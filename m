From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] gpu-screen-recorder-gtk: format with nixfmt-rfc-style
Date: Thu, 05 Sep 2024 18:59:59 +0000
Message-ID: <339874.patch.28f19a446c65@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874/commits/28f19a446c65cb242dfe818098b79d208c7eb846
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gpu-screen-recorder-gtk.nix               | 63 ++++++++++---------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
index b0c19e80a0be..87f1a7fc1d67 100644
--- a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
@@ -1,22 +1,23 @@
-{ stdenv
-, lib
-, fetchurl
-, pkg-config
-, desktop-file-utils
-, makeWrapper
-, meson
-, ninja
-, gtk3
-, libayatana-appindicator
-, libpulseaudio
-, libdrm
-, gpu-screen-recorder
-, libglvnd
-, libX11
-, libXrandr
-, wayland
-, wrapGAppsHook3
-, wrapperDir ? "/run/wrappers/bin"
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  desktop-file-utils,
+  makeWrapper,
+  meson,
+  ninja,
+  gtk3,
+  libayatana-appindicator,
+  libpulseaudio,
+  libdrm,
+  gpu-screen-recorder,
+  libglvnd,
+  libX11,
+  libXrandr,
+  wayland,
+  wrapGAppsHook3,
+  wrapperDir ? "/run/wrappers/bin",
 }:
 
 stdenv.mkDerivation {
@@ -50,16 +51,20 @@ stdenv.mkDerivation {
     wayland
   ];
 
-  preFixup = let
-    gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
-      inherit wrapperDir;
-    };
-  in ''
-    gappsWrapperArgs+=(--prefix PATH : ${wrapperDir})
-    gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gpu-screen-recorder-wrapped ]})
-    # we also append /run/opengl-driver/lib as it otherwise fails to find libcuda.
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}:/run/opengl-driver/lib)
-  '';
+  preFixup =
+    let
+      gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
+        inherit wrapperDir;
+      };
+    in
+    ''
+      gappsWrapperArgs+=(--prefix PATH : ${wrapperDir})
+      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gpu-screen-recorder-wrapped ]})
+      # we also append /run/opengl-driver/lib as it otherwise fails to find libcuda.
+      gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [ libglvnd ]
+      }:/run/opengl-driver/lib)
+    '';
 
   meta = {
     description = "GTK frontend for gpu-screen-recorder.";
