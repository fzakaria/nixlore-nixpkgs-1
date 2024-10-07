From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.vector: 1.5.1 -> 1.5.2
Date: Mon, 07 Oct 2024 12:26:42 +0000
Message-ID: <347072.patch.9a3dff109238@nixpkgs.nixlore.dev>
In-Reply-To: <347072@nixpkgs.nixlore.dev>
References: <347072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347072/commits/9a3dff10923816a93db02bf24f2965c3c42b2c56
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/vector/compare/refs/tags/v1.5.1...v1.5.2

Changelog: https://github.com/scikit-hep/vector/releases/tag/v1.5.2
---
 pkgs/development/python-modules/vector/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
index cf1ed3878e36..df2cffc98b4a 100644
--- a/pkgs/development/python-modules/vector/default.nix
+++ b/pkgs/development/python-modules/vector/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -12,7 +12,7 @@
   numpy,
   packaging,
 
-  # checks
+  # tests
   awkward,
   dask-awkward,
   notebook,
@@ -20,22 +20,18 @@
   papermill,
   pytestCheckHook,
   sympy,
-
-  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "vector";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "vector";
     rev = "refs/tags/v${version}";
-    hash = "sha256-bTCcuJosoR0/n6QiJuCIeE9oPab9RKAbUXXA+sAkX48=";
+    hash = "sha256-lj6ZloBGZqHW0g7lCD7m9zvszJceB9TQ3r6B3Xuj5KE=";
   };
 
   build-system = [
