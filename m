From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpytorch: mark as broken due to underlying sklearn crashes
Date: Wed, 09 Jul 2025 16:41:53 +0000
Message-ID: <423834.patch.5b56f1daaa0b@nixpkgs.nixlore.dev>
In-Reply-To: <423834@nixpkgs.nixlore.dev>
References: <423834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423834/commits/5b56f1daaa0b55124fbe0880c8f433551fe61bfd
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/423831
---
 pkgs/development/python-modules/gpytorch/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index 08db11be0e4f..10eb6d95dc86 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   jaxtyping,
@@ -56,6 +57,9 @@ buildPythonPackage rec {
     "test_t_matmul_matrix"
   ];
 
+  # Testing is broken on Darwin due to a `scikit-learn` issue, see https://github.com/NixOS/nixpkgs/issues/423831
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = with lib; {
     description = "Highly efficient and modular implementation of Gaussian Processes, with GPU acceleration";
     homepage = "https://gpytorch.ai";
