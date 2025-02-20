From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.safety: 3.2.14 -> 3.3.0
Date: Thu, 20 Feb 2025 05:38:33 +0000
Message-ID: <383561.patch.ade171323cd9@nixpkgs.nixlore.dev>
In-Reply-To: <383561@nixpkgs.nixlore.dev>
References: <383561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383561/commits/ade171323cd9e1ac1d6a41194c370ce67e3759a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyupio/safety/compare/refs/tags/3.2.14...3.3.0

Changelog: https://github.com/pyupio/safety/blob/3.3.0/CHANGELOG.md
---
 .../python-modules/safety/default.nix         | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
index e437bd2d311e..68655c1f3025 100644
--- a/pkgs/development/python-modules/safety/default.nix
+++ b/pkgs/development/python-modules/safety/default.nix
@@ -3,17 +3,17 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  hatchling,
   setuptools,
   click,
-  urllib3,
   requests,
   packaging,
   dparse,
   ruamel-yaml,
   jinja2,
+  levenshtein,
   marshmallow,
   authlib,
-  rich,
   typer,
   pydantic,
   safety-schemas,
@@ -22,11 +22,12 @@
   psutil,
   git,
   pytestCheckHook,
+  tomli,
 }:
 
 buildPythonPackage rec {
   pname = "safety";
-  version = "3.2.14";
+  version = "3.3.0";
 
   disabled = pythonOlder "3.8";
 
@@ -36,10 +37,13 @@ buildPythonPackage rec {
     owner = "pyupio";
     repo = "safety";
     tag = version;
-    hash = "sha256-/RB+ota6dnlbJvtOOoIOHD+BjBzZIJRhEOAUQggUgB4=";
+    hash = "sha256-K41ytQhOP3RJ83fbd15cRJD9bAQs+wRnDIBC6XR1bOE=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail python-levenshtein levenshtein
+
     substituteInPlace safety/safety.py \
       --replace-fail "telemetry: bool = True" "telemetry: bool = False"
     substituteInPlace safety/util.py \
@@ -51,24 +55,24 @@ buildPythonPackage rec {
       --replace-fail "telemetry=True" "telemetry=False"
   '';
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     "pydantic"
+    "safety-schemas"
   ];
 
   dependencies = [
     setuptools
     click
-    urllib3
     requests
     packaging
     dparse
     ruamel-yaml
     jinja2
+    levenshtein
     marshmallow
     authlib
-    rich
     typer
     pydantic
     safety-schemas
@@ -80,14 +84,16 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     git
     pytestCheckHook
+    tomli
   ];
 
-  # Disable tests depending on online services
   disabledTests = [
+    # Disable tests depending on online services
     "test_announcements_if_is_not_tty"
     "test_check_live"
     "test_debug_flag"
     "test_get_packages_licenses_without_api_key"
+    "test_init_project"
     "test_validate_with_basic_policy_file"
   ];
 
