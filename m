From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Revert "python3Packages.gpytorch: mark as broken due to underlying sklearn crashes"
Date: Sun, 13 Jul 2025 17:57:40 +0000
Message-ID: <424873.patch.0e125f85d81d@nixpkgs.nixlore.dev>
In-Reply-To: <424873@nixpkgs.nixlore.dev>
References: <424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424873/commits/0e125f85d81d61bbc27157b211f0e87306e17f7d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5b56f1daaa0b55124fbe0880c8f433551fe61bfd.
---
 pkgs/development/python-modules/gpytorch/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index 10eb6d95dc86..08db11be0e4f 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   jaxtyping,
@@ -57,9 +56,6 @@ buildPythonPackage rec {
     "test_t_matmul_matrix"
   ];
 
-  # Testing is broken on Darwin due to a `scikit-learn` issue, see https://github.com/NixOS/nixpkgs/issues/423831
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   meta = with lib; {
     description = "Highly efficient and modular implementation of Gaussian Processes, with GPU acceleration";
     homepage = "https://gpytorch.ai";
