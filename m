From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder: add meta.mainProgram
Date: Fri, 23 Aug 2024 12:41:27 +0000
Message-ID: <336769.patch.80f2cd6d2180@nixpkgs.nixlore.dev>
In-Reply-To: <336769@nixpkgs.nixlore.dev>
References: <336769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336769/commits/80f2cd6d218011177efeed02e0dbefd8f8f529d0
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gpu-screen-recorder/default.nix     | 44 +++++++++----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
index 89fda1154232..663d82640247 100644
--- a/pkgs/applications/video/gpu-screen-recorder/default.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/default.nix
@@ -1,22 +1,23 @@
-{ stdenv
-, lib
-, fetchurl
-, makeWrapper
-, meson
-, ninja
-, pkg-config
-, libXcomposite
-, libpulseaudio
-, ffmpeg
-, wayland
-, libdrm
-, libva
-, libglvnd
-, libXdamage
-, libXi
-, libXrandr
-, libXfixes
-, wrapperDir ? "/run/wrappers/bin"
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  meson,
+  ninja,
+  pkg-config,
+  libXcomposite,
+  libpulseaudio,
+  ffmpeg,
+  wayland,
+  libdrm,
+  libva,
+  libglvnd,
+  libXdamage,
+  libXi,
+  libXrandr,
+  libXfixes,
+  wrapperDir ? "/run/wrappers/bin",
 }:
 
 stdenv.mkDerivation {
@@ -51,9 +52,7 @@ stdenv.mkDerivation {
     libXfixes
   ];
 
-  patches = [
-    ./0001-Don-t-install-systemd-unit-files-using-absolute-path.patch
-  ];
+  patches = [ ./0001-Don-t-install-systemd-unit-files-using-absolute-path.patch ];
 
   mesonFlags = [
     "-Dsystemd=true"
@@ -73,6 +72,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Screen recorder that has minimal impact on system performance by recording a window using the GPU only";
+    mainProgram = "gpu-screen-recorder";
     homepage = "https://git.dec05eba.com/gpu-screen-recorder/about/";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.babbaj ];
