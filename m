From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python312Packages.numba: use a single numpy version; don't propagate it"
Date: Sun, 01 Sep 2024 19:46:34 +0000
Message-ID: <338884.patch.9fe3c868a7df@nixpkgs.nixlore.dev>
In-Reply-To: <338884@nixpkgs.nixlore.dev>
References: <338884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338884/commits/9fe3c868a7df9ae56008848dced802b0e1dce0dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3bad18825ec132da9f34a41f37cc28e26084862e.
Numba doesn't work without NumPy and it's in upstream's setup_requires
as well as install_requires.
---
 pkgs/development/python-modules/numba/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index eec0c6a83a28..9d6e7ff27bd5 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -7,6 +7,7 @@
   python,
   buildPythonPackage,
   setuptools,
+  numpy,
   numpy_2,
   llvmlite,
   libcxx,
@@ -81,6 +82,7 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
+    numpy_2
   ];
 
   nativeBuildInputs = lib.optionals cudaSupport [
@@ -88,12 +90,10 @@ buildPythonPackage rec {
     cudaPackages.cuda_nvcc
   ];
 
-  buildInputs = [
-    # Not propagating it, because it numba can work with either numpy_2 or numpy_1
-    numpy_2
-  ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
+  buildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
 
   dependencies = [
+    numpy
     llvmlite
     setuptools
   ] ++ lib.optionals (pythonOlder "3.9") [ importlib-metadata ];
