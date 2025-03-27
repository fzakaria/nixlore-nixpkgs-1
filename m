From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.deepdiff: 8.2.0 -> 8.4.1
Date: Thu, 27 Mar 2025 11:21:46 +0000
Message-ID: <393688.patch.ceda822f738d@nixpkgs.nixlore.dev>
In-Reply-To: <393688@nixpkgs.nixlore.dev>
References: <393688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393688/commits/ceda822f738d9b91b080c0e353cb5dedac057a30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/seperman/deepdiff/compare/refs/tags/8.2.0...8.4.1

Changelog: https://github.com/seperman/deepdiff/blob/8.4.1/CHANGELOG.md
---
 .../python-modules/deepdiff/default.nix       | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index 508382d0dd48..c8a341dab571 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -2,25 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build-system
   setuptools,
 
   # dependencies
-  click,
   orderly-set,
-  orjson,
 
   # optional-dependencies
-  clevercsv,
+  click,
+  orjson,
+  pyyaml,
 
   # tests
   jsonpickle,
   numpy,
   pytestCheckHook,
   python-dateutil,
-  pyyaml,
   toml,
   tomli-w,
   polars,
@@ -29,16 +27,14 @@
 
 buildPythonPackage rec {
   pname = "deepdiff";
-  version = "8.2.0";
+  version = "8.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "seperman";
     repo = "deepdiff";
     tag = version;
-    hash = "sha256-5RiYVNdKfTRNeqtbKwFdbB5Z12eAMNdaOFCNevR6H6w=";
+    hash = "sha256-RXr+6DLzhnuow9JNqqnNmuehE89eOY4oYn4tw4VSI+A=";
   };
 
   build-system = [
@@ -46,23 +42,16 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    click
     orderly-set
-    orjson
-  ];
-  pythonRelaxDeps = [
-    # Upstream develops this package as well, and from some reason pins this
-    # dependency to a patch version below this one. No significant changes
-    # happend in that release, so we shouldn't worry, especially if tests pass.
-    "orderly-set"
   ];
 
   optional-dependencies = {
     cli = [
-      clevercsv
       click
       pyyaml
-      toml
+    ];
+    optimize = [
+      orjson
     ];
   };
 
@@ -74,7 +63,7 @@ buildPythonPackage rec {
     tomli-w
     polars
     pandas
-  ] ++ optional-dependencies.cli;
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTests = [
     # not compatible with pydantic 2.x
@@ -91,7 +80,7 @@ buildPythonPackage rec {
     description = "Deep Difference and Search of any Python object/data";
     mainProgram = "deep";
     homepage = "https://github.com/seperman/deepdiff";
-    changelog = "https://github.com/seperman/deepdiff/releases/tag/${version}";
+    changelog = "https://github.com/seperman/deepdiff/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       mic92
