From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/71] mlt: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:47 +0000
Message-ID: <306172.patch.5a049200c0a1@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/5a049200c0a12718d6656bf29d18a7f83f3a2bd1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mlt/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
index 2ca4e6b46dc1..ff3653e4fb19 100644
--- a/pkgs/development/libraries/mlt/default.nix
+++ b/pkgs/development/libraries/mlt/default.nix
@@ -1,5 +1,4 @@
-{ config
-, lib
+{ lib
 , stdenv
 , fetchFromGitHub
 , cmake
@@ -21,8 +20,6 @@
 , sox
 , vid-stab
 , darwin
-, cudaSupport ? config.cudaSupport
-, cudaPackages ? { }
 , enableJackrack ? stdenv.isLinux
 , glib
 , ladspa-sdk
@@ -59,8 +56,6 @@ stdenv.mkDerivation rec {
     pkg-config
     which
     makeWrapper
-  ] ++ lib.optionals cudaSupport [
-    cudaPackages.cuda_nvcc
   ] ++ lib.optionals enablePython [
     python3
     swig
@@ -69,7 +64,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    (opencv4.override { inherit ffmpeg; })
+    (lib.getOutput "cxxdev" (opencv4.override { inherit ffmpeg; }))
     ffmpeg
     fftw
     frei0r
@@ -85,8 +80,6 @@ stdenv.mkDerivation rec {
     vid-stab
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk_11_0.frameworks.Accelerate
-  ] ++ lib.optionals cudaSupport [
-    cudaPackages.cuda_cudart
   ] ++ lib.optionals enableJackrack [
     glib
     ladspa-sdk
