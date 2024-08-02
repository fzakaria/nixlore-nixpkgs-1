From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.sphinx: 7.4.7 -> 8.1.3
Date: Fri, 02 Aug 2024 11:58:11 +0000
Message-ID: <331753.patch.76a09d7e3f38@nixpkgs.nixlore.dev>
In-Reply-To: <331753@nixpkgs.nixlore.dev>
References: <331753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331753/commits/76a09d7e3f386f1251adef04afb737d6528233f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sphinx-doc/sphinx/compare/refs/tags/v7.4.7...v8.1.3

Changelog: https://www.sphinx-doc.org/en/master/changes.html
---
 pkgs/development/python-modules/sphinx/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index ab76d6363735..b08e69a7ab6c 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -28,7 +28,6 @@
   sphinxcontrib-serializinghtml,
   sphinxcontrib-websupport,
   tomli,
-  typing-extensions,
 
   # check phase
   defusedxml,
@@ -36,6 +35,7 @@
   html5lib,
   pytestCheckHook,
   pytest-xdist,
+  typing-extensions,
 
   # reverse dependencies to test
   breathe,
@@ -43,7 +43,7 @@
 
 buildPythonPackage rec {
   pname = "sphinx";
-  version = "7.4.7";
+  version = "8.1.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -59,7 +59,7 @@ buildPythonPackage rec {
       mv tests/roots/test-images/{testimäge,testimæge}.png
       sed -i 's/testimäge/testimæge/g' tests/{test_build*.py,roots/test-images/index.rst}
     '';
-    hash = "sha256-/5zH9IdLmTGnn5MY4FFSuZOIeF/x1L9Ga/wp57XrAQo=";
+    hash = "sha256-AObNQz2gKoPHfvC5aoefynXfQMe3bnQpEx6KrLNQBoQ=";
   };
 
   build-system = [ flit-core ];
@@ -127,6 +127,8 @@ buildPythonPackage rec {
       "test_cython"
       # Could not fetch remote image: http://localhost:7777/sphinx.png
       "test_copy_images"
+      # https://github.com/sphinx-doc/sphinx/issues/13223
+      "test_html_multi_line_copyright"
     ]
     ++ lib.optionals (pythonAtLeast "3.12") [
       # https://github.com/sphinx-doc/sphinx/issues/12430
