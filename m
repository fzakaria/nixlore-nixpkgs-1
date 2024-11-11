From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mumps: remove mpi from nativeBuildInputs
Date: Mon, 11 Nov 2024 04:33:22 +0000
Message-ID: <355128.patch.4b9865028895@nixpkgs.nixlore.dev>
In-Reply-To: <355128@nixpkgs.nixlore.dev>
References: <355128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355128/commits/4b9865028895c84295f624788d06a0e851028cf4
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpi should be buildInputs when mpiSupport is true.
since mpi is propogated by scalapack, there is no
need to add mpi to buildInputs.
---
 pkgs/by-name/mu/mumps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 2620d5b602b5..9376fe54ea61 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     gfortran
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames ++ lib.optional mpiSupport mpi;
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   # Parmetis should be placed before scotch to avoid conflict of header file "parmetis.h"
   buildInputs =
