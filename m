From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arpack-mpi: fix test failure on aarch64-linux
Date: Sat, 15 Mar 2025 03:46:38 +0000
Message-ID: <390006.patch.4d1fad5499e1@nixpkgs.nixlore.dev>
In-Reply-To: <390006@nixpkgs.nixlore.dev>
References: <390006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390006/commits/4d1fad5499e1a9ad312288ed775e9cfe1b9fc87a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index dc0fb8d89efa..edda493f34b3 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -2,7 +2,7 @@
 , gfortran, blas, lapack, eigen
 , useMpi ? false
 , mpi
-, openssh
+, mpiCheckPhaseHook
 , igraph
 , useAccel ? false #use Accelerate framework on darwin
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     blas lapack
   ]) ++ lib.optional useMpi mpi;
 
-  nativeCheckInputs = lib.optional useMpi openssh;
+  nativeCheckInputs = lib.optional useMpi mpiCheckPhaseHook;
   checkInputs =
     # work around for `ld: file not found: @rpath/libquadmath.0.dylib`
     # which occurs due to an mpi test linking with `-flat_namespace`
