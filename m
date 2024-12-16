From: "Bartosz Stebel" <bartoszstebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sphinx: re-enable cython test
Date: Mon, 16 Dec 2024 21:53:53 +0000
Message-ID: <365705.patch.df3a05ee34ef@nixpkgs.nixlore.dev>
In-Reply-To: <365705@nixpkgs.nixlore.dev>
References: <365705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365705/commits/df3a05ee34efb5bf6e41598b8629227ec67462ae
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6cad926 updated cython, which fixes the test failure here.
---
 pkgs/development/python-modules/sphinx/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 72e199987a19..05e2166bbd5a 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -31,6 +31,8 @@
   tomli,
 
   # check phase
+  cython,
+  setuptools,
   defusedxml,
   filelock,
   html5lib,
@@ -63,6 +65,12 @@ buildPythonPackage rec {
     hash = "sha256-FoyCpDGDKNN2GMhE7gDpJLmWRWhbMCYlcVEaBTfXSEw=";
   };
 
+  prePatch = ''
+    # Import setuptools before distutils to use setuptools' distutils.
+    # This avoids a dependency loop on Python >=3.12, where distutils was removed from the stdlib.
+    sed -i '/import pyximport/i\    import setuptools' tests/test_extensions/test_ext_autodoc.py
+  '';
+
   build-system = [ flit-core ];
 
   dependencies =
@@ -92,6 +100,8 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    cython
+    setuptools
     defusedxml
     filelock
     html5lib
@@ -125,8 +135,6 @@ buildPythonPackage rec {
       "test_document_toc_only"
       # Assertion error
       "test_gettext_literalblock_additional"
-      # requires cython_0, but fails miserably on 3.11
-      "test_cython"
       # Could not fetch remote image: http://localhost:7777/sphinx.png
       "test_copy_images"
       # ModuleNotFoundError: No module named 'fish_licence.halibut'
