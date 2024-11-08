From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python312Packages.cython_0: 0.29.36 -> 0.29.37.1
Date: Fri, 08 Nov 2024 22:48:34 +0000
Message-ID: <354627.patch.6cad9267f809@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/6cad9267f80918f7e727ea20c70becf77c7f2076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cython/cython/blob/0.29.37.1/CHANGES.rst
---
 pkgs/development/python-modules/cython/0.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
index 8362d6e322ca..3f360fbb704e 100644
--- a/pkgs/development/python-modules/cython/0.nix
+++ b/pkgs/development/python-modules/cython/0.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   fetchpatch,
   setuptools,
   python,
@@ -33,16 +33,17 @@ let
 in
 buildPythonPackage rec {
   pname = "cython";
-  version = "0.29.36";
+  version = "0.29.37.1";
   pyproject = true;
 
   # error: too few arguments to function '_PyLong_AsByteArray'
   disabled = pythonAtLeast "3.13";
 
-  src = fetchPypi {
-    pname = "Cython";
-    inherit version;
-    hash = "sha256-QcDP0tdU44PJ7rle/8mqSrhH0Ml0cHfd18Dctow7wB8=";
+  src = fetchFromGitHub {
+    owner = "cython";
+    repo = "cython";
+    rev = "refs/tags/${version}";
+    hash = "sha256-XsEy2NrG7hq+VXRCRbD4BRaBieU6mVoE0GT52L3mMhs=";
   };
 
   nativeBuildInputs = [
