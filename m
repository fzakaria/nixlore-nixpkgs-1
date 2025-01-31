From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.calmjs-parse: 1.3.2 -> 1.3.3
Date: Fri, 31 Jan 2025 00:42:59 +0000
Message-ID: <378164.patch.3896419a2b4f@nixpkgs.nixlore.dev>
In-Reply-To: <378164@nixpkgs.nixlore.dev>
References: <378164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378164/commits/3896419a2b4ffd135381f72d07a34e2c9716aab8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/calmjs/calmjs.parse/compare/1.3.2...1.3.3

Changelog: https://github.com/calmjs/calmjs.parse/blob/1.3.3/CHANGES.rst
---
 .../python-modules/calmjs-parse/default.nix    | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/calmjs-parse/default.nix b/pkgs/development/python-modules/calmjs-parse/default.nix
index 16722ff9d01d..59818f92153e 100644
--- a/pkgs/development/python-modules/calmjs-parse/default.nix
+++ b/pkgs/development/python-modules/calmjs-parse/default.nix
@@ -4,20 +4,20 @@
   fetchFromGitHub,
   setuptools,
   ply,
-  python,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "calmjs-parse";
-  version = "1.3.2";
+  version = "1.3.3";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "calmjs";
     repo = "calmjs.parse";
-    rev = version;
-    hash = "sha256-+tel9AJFaKqsuSjqS1KPyRjO6iU7V90ECSEYLBdfqZU=";
+    tag = version;
+    hash = "sha256-aGGIwQBHToujc69zzIeEbvmYwLKA5X3bamVWBRmJtSE=";
   };
 
   postPatch = ''
@@ -32,13 +32,9 @@ buildPythonPackage rec {
     ply
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    ${python.interpreter} -m unittest calmjs.parse.tests.make_suite
-
-    runHook postCheck
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "calmjs.parse"
