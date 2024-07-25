From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.sure: migrate to pyproject
Date: Thu, 25 Jul 2024 21:26:46 +0000
Message-ID: <330012.patch.3b6f64bb88bd@nixpkgs.nixlore.dev>
In-Reply-To: <330012@nixpkgs.nixlore.dev>
References: <330012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330012/commits/3b6f64bb88bd0ac8ce31b85068e5df19add2296a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix
---
 pkgs/development/python-modules/sure/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sure/default.nix b/pkgs/development/python-modules/sure/default.nix
index c22d89270583..62c0a3e09ccd 100644
--- a/pkgs/development/python-modules/sure/default.nix
+++ b/pkgs/development/python-modules/sure/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pytestCheckHook,
   mock,
   six,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "sure";
   version = "2.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = isPyPy;
 
@@ -26,13 +27,14 @@ buildPythonPackage rec {
       --replace-fail "--cov=sure" ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+  dependencies = [ six ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
     mock
-    six
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   disabledTestPaths = [
     "tests/test_old_api.py" # require nose
   ];
