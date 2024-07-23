From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_vkquake:_1.22.3_=E2=86=92_1.31.0?=
Date: Tue, 23 Jul 2024 04:07:32 +0000
Message-ID: <329327.patch.950184cf58fd@nixpkgs.nixlore.dev>
In-Reply-To: <329327@nixpkgs.nixlore.dev>
References: <329327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329327/commits/950184cf58fd257d2b7fab6400d8e59e19c4b6bc
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Novum/vkQuake/releases/tag/1.31.0
---
 pkgs/games/quakespasm/vulkan.nix | 43 +++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 81c49e5a017c..2f91ff92c0eb 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -1,30 +1,52 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper
-, SDL2, gzip, libvorbis, libmad, vulkan-headers, vulkan-loader, moltenvk
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  glslang,
+  pkg-config,
+  flac,
+  libopus,
+  opusfile,
+  makeWrapper,
+  SDL2,
+  gzip,
+  libvorbis,
+  libmad,
+  vulkan-headers,
+  vulkan-loader,
+  moltenvk,
 }:
 
 stdenv.mkDerivation rec {
   pname = "vkquake";
-  version = "1.22.3";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "Novum";
     repo = "vkQuake";
     rev = version;
-    sha256 = "sha256-+8DU1QT3Lgqf1AIReVnXQ2Lq6R6eBb8VjdkJfAn/Rtc=";
+    sha256 = "sha256-3xWwqN0EcwDMEhVxfLa0bMMClM+zELEFWzO/EJvPNs0=";
   };
 
-  sourceRoot = "${src.name}/Quake";
-
   nativeBuildInputs = [
     makeWrapper
+    glslang
+    meson
+    ninja
+    pkg-config
     vulkan-headers
   ];
 
   buildInputs = [
-    gzip
     SDL2
-    libvorbis
+    flac
+    gzip
     libmad
+    libopus
+    libvorbis
+    opusfile
     vulkan-loader
   ] ++ lib.optional stdenv.isDarwin moltenvk;
 
@@ -34,19 +56,16 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/bin"
   '';
 
-  makeFlags = [ "prefix=$(out) bindir=$(out)/bin" ];
-
   env = lib.optionalAttrs stdenv.isDarwin {
     NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
   };
 
   postFixup = ''
+    cp vkquake "$out/bin"
     wrapProgram $out/bin/vkquake \
       --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib
   '';
 
-  enableParallelBuilding = true;
-
   meta = with lib; {
     description = "Vulkan Quake port based on QuakeSpasm";
     mainProgram = "vkquake";
