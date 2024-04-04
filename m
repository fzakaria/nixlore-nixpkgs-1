From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.rstcheck: 6.2.1 -> 6.2.1
Date: Thu, 04 Apr 2024 08:25:14 +0000
Message-ID: <301476.patch.8eaec63adca8@nixpkgs.nixlore.dev>
In-Reply-To: <301476@nixpkgs.nixlore.dev>
References: <301476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301476/commits/8eaec63adca8d6ba736ccc79a27c285763178eb9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rstcheck/rstcheck/compare/refs/tags/v6.2.1...v6.2.1

Changelog: https://github.com/rstcheck/rstcheck/blob/v6.2.1/CHANGELOG.md
---
 .../python-modules/rstcheck/default.nix       | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index 3e648e792b20..2cebca7ba5ae 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -1,14 +1,14 @@
-{ stdenv
-, lib
+{ lib
+, stdenv
 , buildPythonPackage
 , docutils
 , fetchFromGitHub
 , importlib-metadata
-, poetry-core
+, setuptools
+, setuptools-scm
 , pydantic
 , pytestCheckHook
 , pythonOlder
-, pythonRelaxDepsHook
 , rstcheck-core
 , typer
 , types-docutils
@@ -17,32 +17,27 @@
 
 buildPythonPackage rec {
   pname = "rstcheck";
-  version = "6.1.2";
-  format = "pyproject";
+  version = "6.2.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "rstcheck";
-    repo = pname;
+    repo = "rstcheck";
     rev = "refs/tags/v${version}";
-    hash = "sha256-UMByfnnP1va3v1IgyQL0f3kC+W6HoiWScb7U2FAvWkU=";
+    hash = "sha256-S04l+x/rIc/XSvq2lSKCQp6KK5mmKI2mOgPgJ3WKe5M=";
   };
 
-  pythonRelaxDeps = [
-    "typer"
-  ];
-
   nativeBuildInputs = [
-    poetry-core
-    pythonRelaxDepsHook
+    setuptools
+    setuptools-scm
   ];
 
   propagatedBuildInputs = [
     docutils
     rstcheck-core
     types-docutils
-    typing-extensions
     pydantic
     typer
   ] ++ lib.optionals (pythonOlder "3.8") [
@@ -71,10 +66,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Checks syntax of reStructuredText and code blocks nested within it";
-    mainProgram = "rstcheck";
     homepage = "https://github.com/myint/rstcheck";
     changelog = "https://github.com/rstcheck/rstcheck/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ staccato ];
+    mainProgram = "rstcheck";
   };
 }
