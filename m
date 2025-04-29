From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hatari: 2.3.1 -> 2.5.0
Date: Tue, 29 Apr 2025 21:50:22 +0000
Message-ID: <402920.patch.c234cae7faf6@nixpkgs.nixlore.dev>
In-Reply-To: <402920@nixpkgs.nixlore.dev>
References: <402920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402920/commits/c234cae7faf6b8871bb03cbbcad2ebad4e7843e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://framagit.org/hatari/hatari/-/compare/refs/tags/v2.3.1...2.5.0
---
 pkgs/by-name/ha/hatari/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ha/hatari/package.nix b/pkgs/by-name/ha/hatari/package.nix
index 5b654b3ab0d4..235851e2ba95 100644
--- a/pkgs/by-name/ha/hatari/package.nix
+++ b/pkgs/by-name/ha/hatari/package.nix
@@ -1,28 +1,32 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  zlib,
-  SDL,
+  fetchFromGitLab,
   cmake,
+  zlib,
+  SDL2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hatari";
-  version = "2.3.1";
+  version = "2.5.0";
 
-  src = fetchurl {
-    url = "https://download.tuxfamily.org/hatari/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-RKL2LKmV442eCHSAaVbwucPMhOqJ4BaaY4SbY807ZL0=";
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "hatari";
+    repo = "hatari";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RC+KA6rNG4Hk3dvTtejiHl9+pPHImALF0Ho5QuTtjz4=";
   };
 
   # For pthread_cancel
   cmakeFlags = [ "-DCMAKE_EXE_LINKER_FLAGS=-lgcc_s" ];
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [
     zlib
-    SDL
+    SDL2
   ];
 
   meta = {
@@ -32,4 +36,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
