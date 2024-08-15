From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: fix missing libgfortran.so dependency
Date: Thu, 15 Aug 2024 19:44:44 +0000
Message-ID: <334941.patch.f64849977d80@nixpkgs.nixlore.dev>
In-Reply-To: <334941@nixpkgs.nixlore.dev>
References: <334941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334941/commits/f64849977d80eecb0eda825f75041bad7b86d297
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/magma/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
index 08dac598f7d9..b1b2b80be0fc 100644
--- a/pkgs/development/libraries/science/math/magma/generic.nix
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -31,7 +31,7 @@
 
 
 let
-  inherit (lib) lists strings trivial;
+  inherit (lib) getLib lists strings trivial;
   inherit (magmaRelease) version hash supportedGpuTargets;
 
   # Per https://icl.utk.edu/magma/downloads, support for CUDA 12 wasn't added until 2.7.1.
@@ -133,6 +133,7 @@ stdenv.mkDerivation {
     lapack
     blas
     python3
+    (getLib gfortran.cc) # libgfortran.so
   ] ++ lists.optionals cudaSupport (with effectiveCudaPackages; [
     cuda_cudart # cuda_runtime.h
     libcublas # cublas_v2.h
