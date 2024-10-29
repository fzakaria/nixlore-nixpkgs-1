From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mumps: propagate buildInputs
Date: Tue, 29 Oct 2024 14:11:58 +0000
Message-ID: <352118.patch.5cab7319a98b@nixpkgs.nixlore.dev>
In-Reply-To: <352118@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118/commits/5cab7319a98b3865c86dd73a9c60204c18fc3d0d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 2620d5b602b5..77c8867a182a 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -105,12 +105,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     gfortran
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames ++ lib.optional mpiSupport mpi;
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   # Parmetis should be placed before scotch to avoid conflict of header file "parmetis.h"
-  buildInputs =
+  propagatedBuildInputs =
     lib.optional withParmetis parmetis
-    ++ lib.optional mpiSupport scalapack
+    ++ lib.optionals mpiSupport [
+      mpi
+      scalapack
+    ]
     ++ [
       blas
       lapack
