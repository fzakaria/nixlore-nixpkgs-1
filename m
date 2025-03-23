From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] petsc: add mumps,scalapack,ptscotch to commonDeps in petsc
Date: Sun, 23 Mar 2025 13:59:51 +0000
Message-ID: <392392.patch.f75b5cfe460b@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/f75b5cfe460b3a14d14b5e8677daa25f3e2da4c7
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 712e56abba41..f6e392282e02 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -27,10 +27,10 @@
   withHdf5 ? withCommonDeps,
   withMetis ? withCommonDeps,
   withZlib ? withP4est,
-  withScalapack ? withFullDeps,
+  withScalapack ? withCommonDeps && mpiSupport,
   withParmetis ? withFullDeps, # parmetis is unfree
-  withPtscotch ? withFullDeps,
-  withMumps ? withFullDeps,
+  withPtscotch ? withCommonDeps && mpiSupport,
+  withMumps ? withCommonDeps,
   withP4est ? withFullDeps,
 
   # External libraries
@@ -58,7 +58,7 @@ assert withParmetis -> (withMetis && mpiSupport);
 
 assert withPtscotch -> mpiSupport;
 assert withScalapack -> mpiSupport;
-assert withMumps -> withScalapack;
+assert (withMumps && mpiSupport) -> withScalapack;
 
 let
   petscPackages = lib.makeScope newScope (self: {
@@ -167,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withPtscotch "--with-ptscotch=1"
     ++ lib.optional withScalapack "--with-scalapack=1"
     ++ lib.optional withMumps "--with-mumps=1"
+    ++ lib.optional (withMumps && !mpiSupport) "--with-mumps-serial=1"
     ++ lib.optional withP4est "--with-p4est=1"
     ++ lib.optional withZlib "--with-zlib=1"
     ++ lib.optional withHdf5 "--with-hdf5=1";
