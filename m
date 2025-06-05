From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mumps: sort inputs order
Date: Thu, 05 Jun 2025 20:10:21 +0000
Message-ID: <414327.patch.e1618e63d9f0@nixpkgs.nixlore.dev>
In-Reply-To: <414327@nixpkgs.nixlore.dev>
References: <414327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414327/commits/e1618e63d9f0ef50948df5a1b94ce743651ea6c9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 1b79186b4724..83a2b3c0aaf8 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -1,19 +1,19 @@
 {
-  blas,
+  lib,
+  stdenv,
   fetchzip,
   gfortran,
+  fixDarwinDylibNames,
+  blas,
   lapack,
-  lib,
+  scalapack,
+  scotch,
   metis,
   parmetis,
+  mpiCheckPhaseHook,
+  mpiSupport ? false,
   withParmetis ? false, # default to false due to unfree license
-  scotch,
   withPtScotch ? mpiSupport,
-  stdenv,
-  fixDarwinDylibNames,
-  mpiSupport ? false,
-  mpiCheckPhaseHook,
-  scalapack,
 }:
 assert withParmetis -> mpiSupport;
 assert withPtScotch -> mpiSupport;
