From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] petsc: do not install examples by default
Date: Thu, 13 Mar 2025 23:11:54 +0000
Message-ID: <389678.patch.0cbe02b3385d@nixpkgs.nixlore.dev>
In-Reply-To: <389678@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678/commits/0cbe02b3385dbcbbf5c16942ee6d2d1391f65d80
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Petsc examples take up 58M and can be found in source code.
Thus we do not ship petsc with examples by default.
---
 pkgs/by-name/pe/petsc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index c3a642e0656c..70a0e5e76970 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -19,6 +19,7 @@
   petsc-precision ? "double",
   mpiSupport ? true,
   withPetsc4py ? false, # petsc python binding
+  withExamples ? false,
   withFullDeps ? false, # full External libraries support
 
   # External libraries options
@@ -165,6 +166,8 @@ stdenv.mkDerivation rec {
 
   configureScript = "python ./configure";
 
+  installTargets = [ (if withExamples then "install" else "install-lib") ];
+
   enableParallelBuilding = true;
 
   # This is needed as the checks need to compile and link the test cases with
