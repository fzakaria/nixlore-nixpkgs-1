From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] performous: fix build with ffmpeg 7
Date: Thu, 07 Nov 2024 03:06:44 +0000
Message-ID: <354129.patch.c357e610d995@nixpkgs.nixlore.dev>
In-Reply-To: <354129@nixpkgs.nixlore.dev>
References: <354129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354129/commits/c357e610d995d1042f12a840cdac97c99d80cad6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/performous/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pe/performous/package.nix b/pkgs/by-name/pe/performous/package.nix
index 50d33f01d867..f1082473cf98 100644
--- a/pkgs/by-name/pe/performous/package.nix
+++ b/pkgs/by-name/pe/performous/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   SDL2,
   aubio,
   boost,
@@ -43,6 +44,12 @@ stdenv.mkDerivation rec {
   patches = [
     ./performous-cmake.patch
     ./performous-fftw.patch
+    (fetchpatch {
+      name = "performous-ffmpeg.patch";
+      url = "https://github.com/performous/performous/commit/f26c27bf74b85fa3e3b150682ab9ecf9aecb3c50.patch";
+      excludes = [ ".github/workflows/macos.yml" ];
+      hash = "sha256-cQVelET/g2Kx2PlV3pspjEoNIwwn5Yz6enYl5vCMMKo=";
+    })
   ];
 
   postPatch = ''
