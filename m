From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tree-sitter-grammars: address dynamic linking issue
Date: Thu, 26 Jun 2025 10:52:22 +0000
Message-ID: <420196.patch.9cf0bff41b2d@nixpkgs.nixlore.dev>
In-Reply-To: <420196@nixpkgs.nixlore.dev>
References: <420196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420196/commits/9cf0bff41b2d1ff5e051ee01d686b0f64cfdfaa9
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before this change, downstream users of tree sitter grammar python
packages must patch `DYLD_LIBRARY_PATH` to include the grammar path

this change preloads the grammar parser object in the python module
before importing the binding

Reported-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../tree-sitter-grammars/default.nix          | 32 +++++++++++++++----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
index d87ded63867c..c385aa1db3f8 100644
--- a/pkgs/development/python-modules/tree-sitter-grammars/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
@@ -32,11 +32,27 @@ buildPythonPackage {
     name = "${drvPrefix}-source";
     paths = [
       (writeTextDir "${snakeCaseName}/__init__.py" ''
+        # AUTO-GENERATED DO NOT EDIT
+
+        # preload the parser object before importing c binding
+        # this way we can avoid dynamic linker kicking in when
+        # downstream code imports this python module
+        import ctypes
+        import sys
+        import os
+        parser = "${grammarDrv}/parser"
+        try:
+            ctypes.CDLL(parser, mode=ctypes.RTLD_GLOBAL) # cached
+        except OSError as e:
+            raise ImportError(f"cannot load tree-sitter parser object from {parser}: {e}")
+
+        # expose binding
         from ._binding import language
-
         __all__ = ["language"]
       '')
       (writeTextDir "${snakeCaseName}/binding.c" ''
+        // AUTO-GENERATED DO NOT EDIT
+
         #include <Python.h>
 
         typedef struct TSLanguage TSLanguage;
@@ -66,6 +82,8 @@ buildPythonPackage {
         }
       '')
       (writeTextDir "setup.py" ''
+        # AUTO-GENERATED DO NOT EDIT
+
         from platform import system
         from setuptools import Extension, setup
 
@@ -86,6 +104,8 @@ buildPythonPackage {
         )
       '')
       (writeTextDir "pyproject.toml" ''
+        # AUTO-GENERATED DO NOT EDIT
+
         [build-system]
         requires = ["setuptools", "wheel"]
         build-backend = "setuptools.build_meta"
@@ -115,6 +135,8 @@ buildPythonPackage {
         build-frontend = "build"
       '')
       (writeTextDir "tests/test_language.py" ''
+        # AUTO-GENERATED DO NOT EDIT
+
         from ${snakeCaseName} import language
         from tree_sitter import Language, Parser
 
@@ -125,18 +147,13 @@ buildPythonPackage {
         def test_language():
           lang = Language(language())
           assert lang is not None
-          parser = Parser()
-          parser.language = lang
+          parser = Parser(lang)
           tree = parser.parse(bytes("", "utf-8"))
           assert tree is not None
       '')
     ];
   };
 
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export DYLD_LIBRARY_PATH="${grammarDrv}"
-  '';
-
   preCheck = ''
     # https://github.com/NixOS/nixpkgs/issues/255262
     rm -r ${snakeCaseName}
@@ -148,6 +165,7 @@ buildPythonPackage {
     tree-sitter
     pytestCheckHook
   ];
+
   pythonImportsCheck = [ snakeCaseName ];
 
   meta = {
