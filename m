From: "Bartosz Stebel" <bartoszstebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cython_0: 0.29.36 -> 0.29.37
Date: Fri, 13 Sep 2024 18:59:52 +0000
Message-ID: <341644.patch.669fbb71b1d2@nixpkgs.nixlore.dev>
In-Reply-To: <341644@nixpkgs.nixlore.dev>
References: <341644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341644/commits/669fbb71b1d2a28bb983a3a3b131aabd83102136
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reenable cython tests in sphinx, as this fixes them.

Changelog: https://github.com/cython/cython/blob/master/CHANGES.rst#02937-2023-12-18
---
 pkgs/development/python-modules/cython/0.nix       | 4 ++--
 pkgs/development/python-modules/sphinx/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
index 8dc7db31fe3f..497f1de59d92 100644
--- a/pkgs/development/python-modules/cython/0.nix
+++ b/pkgs/development/python-modules/cython/0.nix
@@ -32,13 +32,13 @@ let
 in
 buildPythonPackage rec {
   pname = "cython";
-  version = "0.29.36";
+  version = "0.29.37";
   pyproject = true;
 
   src = fetchPypi {
     pname = "Cython";
     inherit version;
-    hash = "sha256-QcDP0tdU44PJ7rle/8mqSrhH0Ml0cHfd18Dctow7wB8=";
+    hash = "sha256-+BPUpt2Ure5dT/JmGR0dlb9tQWSk+sxTVCLAIbJQTPs=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 16e2a81e5043..63d486cd84b2 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -31,6 +31,7 @@
   tomli,
 
   # check phase
+  cython_0,
   defusedxml,
   filelock,
   html5lib,
@@ -94,6 +95,7 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    cython_0
     defusedxml
     filelock
     html5lib
@@ -121,8 +123,6 @@ buildPythonPackage rec {
       "test_class_alias_having_doccomment"
       "test_class_alias_for_imported_object_having_doccomment"
       "test_decorators"
-      # requires cython_0, but fails miserably on 3.11
-      "test_cython"
       # Could not fetch remote image: http://localhost:7777/sphinx.png
       "test_copy_images"
     ]
