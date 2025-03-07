From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python313Packages.myst-parser: 4.0.0 -> 4.0.1
Date: Fri, 07 Mar 2025 09:57:49 +0000
Message-ID: <387840.patch.0ce85af576db@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/0ce85af576dbf0422ed0b11988380572bc154288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://raw.githubusercontent.com/executablebooks/MyST-Parser/v4.0.1/CHANGELOG.md
---
 .../python-modules/myst-parser/default.nix    | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
index 681a73f05723..8e1ab236ac48 100644
--- a/pkgs/development/python-modules/myst-parser/default.nix
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   flit-core,
   pythonOlder,
   defusedxml,
@@ -21,8 +20,8 @@
 }:
 buildPythonPackage rec {
   pname = "myst-parser";
-  version = "4.0.0";
-  format = "pyproject";
+  version = "4.0.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.10";
 
@@ -30,17 +29,9 @@ buildPythonPackage rec {
     owner = "executablebooks";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-QbFENC/Msc4pkEOPdDztjyl+2TXtAbMTHPJNAsUB978=";
+    hash = "sha256-/Prauz4zuJY39EK2BmgBbH1uwjF4K38e5X5hPYwRBl0=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # Sphinx 8.1 compat
-      url = "https://github.com/executablebooks/MyST-Parser/commit/9fe724ebf1d02fd979632d82387f802c91e0d6f6.patch";
-      hash = "sha256-KkAV9tP+dFax9KuxqkhqNlGWx6wSO6M2dWpah+GYG0E=";
-    })
-  ];
-
   build-system = [ flit-core ];
 
   dependencies = [
@@ -63,9 +54,12 @@ buildPythonPackage rec {
   ] ++ markdown-it-py.optional-dependencies.linkify;
 
   disabledTests = [
-    # sphinx 7.4 compat
-    "test_amsmath"
-    # pygments 2.19 compat
+    # sphinx 8.2 compat
+    # https://github.com/executablebooks/MyST-Parser/issues/1030
+    "test_sphinx_directives"
+    "test_references_singlehtml"
+    "test_extended_syntaxes"
+    "test_fieldlist_extension"
     "test_includes"
   ];
 
