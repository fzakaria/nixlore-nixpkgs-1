From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] primme: fix formatting using nixfmt
Date: Fri, 06 Sep 2024 11:37:49 +0000
Message-ID: <340062.patch.ca8c5b238466@nixpkgs.nixlore.dev>
In-Reply-To: <340062@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062/commits/ca8c5b238466121aec9b83111e1e313af8efd176
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/primme/default.nix | 25 ++++++++-----
 .../python-modules/primme/default.nix         | 36 ++++++++++++-------
 2 files changed, 39 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/science/math/primme/default.nix b/pkgs/development/libraries/science/math/primme/default.nix
index f363824e6ba5..da7d0833eefb 100644
--- a/pkgs/development/libraries/science/math/primme/default.nix
+++ b/pkgs/development/libraries/science/math/primme/default.nix
@@ -1,10 +1,11 @@
-{ blas
-, gnumake
-, fetchFromGitHub
-, gfortran
-, lapack
-, lib
-, stdenv
+{
+  blas,
+  gnumake,
+  fetchFromGitHub,
+  gfortran,
+  lapack,
+  lib,
+  stdenv,
 }:
 
 stdenv.mkDerivation {
@@ -22,8 +23,14 @@ stdenv.mkDerivation {
 
   makeFlags = lib.optionals blas.isILP64 [ "CFLAGS='$CFLAGS -DPRIMME_BLASINT_SIZE=64'" ];
 
-  nativeBuildInputs = [ gnumake gfortran ];
-  buildInputs = [ blas lapack ];
+  nativeBuildInputs = [
+    gnumake
+    gfortran
+  ];
+  buildInputs = [
+    blas
+    lapack
+  ];
 
   enableParallelBuilding = true;
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
diff --git a/pkgs/development/python-modules/primme/default.nix b/pkgs/development/python-modules/primme/default.nix
index 3b7bd696b8b2..f00c4e92a256 100644
--- a/pkgs/development/python-modules/primme/default.nix
+++ b/pkgs/development/python-modules/primme/default.nix
@@ -1,13 +1,14 @@
-{ lib
-, fetchFromGitHub
-, buildPythonPackage
-, blas
-, lapack
-, numpy
-, scipy
-, setuptools
-, cython
-, doCheck ? true
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  blas,
+  lapack,
+  numpy,
+  scipy,
+  setuptools,
+  cython,
+  doCheck ? true,
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
@@ -36,9 +37,18 @@ buildPythonPackage {
 
   strictDeps = true;
 
-  buildInputs = [ blas lapack ];
-  nativeBuildInputs = [ cython setuptools ];
-  propagatedBuildInputs = [ numpy scipy ];
+  buildInputs = [
+    blas
+    lapack
+  ];
+  nativeBuildInputs = [
+    cython
+    setuptools
+  ];
+  propagatedBuildInputs = [
+    numpy
+    scipy
+  ];
 
   enableParallelBuilding = true;
   inherit doCheck;
