From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] faiss: use autoAddDriverRunpath
Date: Sun, 28 Jul 2024 01:59:49 +0000
Message-ID: <330555.patch.8b2b3b6a4182@nixpkgs.nixlore.dev>
In-Reply-To: <330555@nixpkgs.nixlore.dev>
References: <330555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330555/commits/8b2b3b6a41823b327b60e602de363fc45ce9128b
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/faiss/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 816e4d8868f6..5ef390b2e1ff 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -11,7 +11,7 @@
   llvmPackages,
   blas,
   swig,
-  addDriverRunpath,
+  autoAddDriverRunpath,
   optLevel ?
     let
       optLevels =
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     [ cmake ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
-      addDriverRunpath
+      autoAddDriverRunpath
     ]
     ++ lib.optionals pythonSupport [
       pythonPackages.python
@@ -127,11 +127,6 @@ stdenv.mkDerivation {
       cp faiss/python/dist/*.whl "$dist/"
     '';
 
-  postFixup = lib.optionalString (pythonSupport && cudaSupport) ''
-    addDriverRunpath $out/${pythonPackages.python.sitePackages}/faiss/*.so
-    addDriverRunpath $demos/bin/*
-  '';
-
   passthru = {
     inherit cudaSupport cudaPackages pythonSupport;
 
