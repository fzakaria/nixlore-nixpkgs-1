From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.safety: 3.3.0 -> 3.3.1
Date: Mon, 24 Feb 2025 22:47:12 +0000
Message-ID: <384880.patch.1838005de0df@nixpkgs.nixlore.dev>
In-Reply-To: <384880@nixpkgs.nixlore.dev>
References: <384880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384880/commits/1838005de0dff192a46ddb612d61032bd7528b02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyupio/safety/compare/refs/tags/3.3.0...3.3.1

Changelog: https://github.com/pyupio/safety/blob/3.3.1/CHANGELOG.md
---
 .../development/python-modules/safety/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
index 68655c1f3025..ffbbe1092b13 100644
--- a/pkgs/development/python-modules/safety/default.nix
+++ b/pkgs/development/python-modules/safety/default.nix
@@ -11,8 +11,8 @@
   dparse,
   ruamel-yaml,
   jinja2,
-  levenshtein,
   marshmallow,
+  nltk,
   authlib,
   typer,
   pydantic,
@@ -27,23 +27,17 @@
 
 buildPythonPackage rec {
   pname = "safety";
-  version = "3.3.0";
-
-  disabled = pythonOlder "3.8";
-
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyupio";
     repo = "safety";
     tag = version;
-    hash = "sha256-K41ytQhOP3RJ83fbd15cRJD9bAQs+wRnDIBC6XR1bOE=";
+    hash = "sha256-u+ysRpWLHDQdNRBSlYXz80e/MCT4smmv/YX8sfIrn24=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail python-levenshtein levenshtein
-
     substituteInPlace safety/safety.py \
       --replace-fail "telemetry: bool = True" "telemetry: bool = False"
     substituteInPlace safety/util.py \
@@ -59,7 +53,6 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "pydantic"
-    "safety-schemas"
   ];
 
   dependencies = [
@@ -70,8 +63,8 @@ buildPythonPackage rec {
     dparse
     ruamel-yaml
     jinja2
-    levenshtein
     marshmallow
+    nltk
     authlib
     typer
     pydantic
