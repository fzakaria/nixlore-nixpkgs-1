From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] petsc: patch shebang in template string of example_template.py
Date: Thu, 13 Mar 2025 23:12:00 +0000
Message-ID: <389678.patch.e3b2cfa523cf@nixpkgs.nixlore.dev>
In-Reply-To: <389678@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678/commits/e3b2cfa523cf588edf83459b23d62af8b3f1c845
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch does not fix the shebang at the begining of the example_template.py file.
It only replaces the shebang in the template string of that file.
---
 pkgs/by-name/pe/petsc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index cb9470b47428..8e0abca000e2 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -11,6 +11,7 @@
   zlib, # propagated by p4est but required by petsc
   mpi, # generic mpi dependency
   mpiCheckPhaseHook,
+  bash,
 
   # Build options
   petsc-optimized ? true,
@@ -99,6 +100,9 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs ./lib/petsc/bin
+
+    substituteInPlace config/example_template.py \
+      --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"
   '';
 
   configureFlags =
