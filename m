From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] petsc: fix configureFlags for blaslapack
Date: Sun, 20 Apr 2025 16:28:24 +0000
Message-ID: <400357.patch.cfd75a2e8fb2@nixpkgs.nixlore.dev>
In-Reply-To: <400357@nixpkgs.nixlore.dev>
References: <400357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400357/commits/cfd75a2e8fb219696a0b93df53003261d42934d4
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index d394c69ce2c4..8370e794681f 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -161,8 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags =
     [
-      "--with-blas=1"
-      "--with-lapack=1"
+      "--with-blaslapack=1"
       "--with-scalar-type=${scalarType}"
       "--with-precision=${precision}"
       "--with-mpi=${if mpiSupport then "1" else "0"}"
