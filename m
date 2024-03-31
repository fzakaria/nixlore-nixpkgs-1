From: "Todd Brown" <todd.brown@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxpwa: add libs for audio and video support
Date: Sun, 31 Mar 2024 13:59:50 +0000
Message-ID: <300482.patch.2d8675c56551@nixpkgs.nixlore.dev>
In-Reply-To: <300482@nixpkgs.nixlore.dev>
References: <300482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300482/commits/2d8675c56551b433a104411fbc688aecdd0760ff
X-GitHub-Login: mrbrownt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added libs used in firefox/wrapper.nix
---
 pkgs/by-name/fi/firefoxpwa/package.nix | 65 ++++++++++++++++++--------
 1 file changed, 45 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index 971d5ac16fde..f0b0d52db038 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -1,22 +1,28 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, makeWrapper
-, pkg-config
-, installShellFiles
-, firefox-unwrapped
-, openssl
-, stdenv
-, udev
-, libva
-, mesa
-, libnotify
-, xorg
-, cups
-, pciutils
-, libcanberra-gtk3
-, extraLibs ? [ ]
-, nixosTests
+{
+  extraLibs ? [ ],
+  fetchFromGitHub,
+  firefox-unwrapped,
+  installShellFiles,
+  lib,
+  libcanberra-gtk3,
+  makeWrapper,
+  nixosTests,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  # Firefox req'd libs
+  cups,
+  ffmpeg,
+  libglvnd,
+  libnotify,
+  libpulseaudio,
+  libva,
+  mesa,
+  pciutils,
+  pipewire,
+  udev,
+  xorg,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -55,7 +61,26 @@ rustPlatform.buildRustPackage rec {
   completions = "target/${stdenv.targetPlatform.config}/release/completions";
 
   gtk_modules = map (x: x + x.gtkModule) [ libcanberra-gtk3 ];
-  libs = let libs = lib.optionals stdenv.isLinux [ udev libva mesa libnotify xorg.libXScrnSaver cups pciutils ] ++ gtk_modules ++ extraLibs; in lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;
+  libs =
+    let
+      libs =
+        lib.optionals stdenv.isLinux [
+          cups
+          ffmpeg
+          libglvnd
+          libnotify
+          libpulseaudio
+          libva
+          mesa
+          pciutils
+          pipewire
+          udev
+          xorg.libXScrnSaver
+        ]
+        ++ gtk_modules
+        ++ extraLibs;
+    in
+    lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;
 
   postInstall = ''
     # Runtime
