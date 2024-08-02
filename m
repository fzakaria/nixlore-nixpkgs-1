From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] febio: format with `nixfmt-rfc-style`
Date: Fri, 02 Aug 2024 22:18:57 +0000
Message-ID: <331864.patch.f832d1cd9c41@nixpkgs.nixlore.dev>
In-Reply-To: <331864@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864/commits/f832d1cd9c4124e2893329ddf364b8e66d7c6150
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/febio/package.nix | 33 +++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
index d0c54b8b157d..4e37ebd76495 100644
--- a/pkgs/by-name/fe/febio/package.nix
+++ b/pkgs/by-name/fe/febio/package.nix
@@ -1,6 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, cmake, boost, eigen, libxml2, mpi, python3
-, mklSupport ? true, mkl
-, substituteAll
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  eigen,
+  libxml2,
+  mpi,
+  python3,
+  mklSupport ? true,
+  mkl,
+  substituteAll,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,14 +26,12 @@ stdenv.mkDerivation rec {
 
   patches = [
     (substituteAll {
-      src = ./fix-cmake.patch;  # cannot find mkl libraries without this
+      src = ./fix-cmake.patch; # cannot find mkl libraries without this
       so = stdenv.hostPlatform.extensions.sharedLibrary;
     })
   ];
 
-  cmakeFlags = lib.optional mklSupport "-DUSE_MKL=On"
-    ++ lib.optional mklSupport "-DMKLROOT=${mkl}"
-  ;
+  cmakeFlags = lib.optional mklSupport "-DUSE_MKL=On" ++ lib.optional mklSupport "-DMKLROOT=${mkl}";
 
   env.CXXFLAGS = lib.optionalString stdenv.isLinux "-include cstring";
 
@@ -47,9 +55,14 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy ]
-   ++ lib.optional mklSupport mkl
-  ;
+  buildInputs = [
+    boost
+    eigen
+    libxml2
+    mpi
+    python3
+    python3.pkgs.numpy
+  ] ++ lib.optional mklSupport mkl;
 
   meta = {
     description = "FEBio Suite Solver";
