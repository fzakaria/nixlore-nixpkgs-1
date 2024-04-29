From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.typed-settings: format with nixfmt
Date: Mon, 29 Apr 2024 15:08:26 +0000
Message-ID: <307771.patch.a2ad4b5d70c5@nixpkgs.nixlore.dev>
In-Reply-To: <307771@nixpkgs.nixlore.dev>
References: <307771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307771/commits/a2ad4b5d70c5fe441e2bbc5c2463442352ac2cf4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typed-settings/default.nix | 67 +++++++------------
 1 file changed, 25 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/typed-settings/default.nix b/pkgs/development/python-modules/typed-settings/default.nix
index 875070b18c94..fe2ebd26d7d1 100644
--- a/pkgs/development/python-modules/typed-settings/default.nix
+++ b/pkgs/development/python-modules/typed-settings/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, attrs
-, buildPythonPackage
-, cattrs
-, click
-, click-option-group
-, fetchPypi
-, hatchling
-, jinja2
-, pydantic
-, pytestCheckHook
-, pythonOlder
-, tomli
-, typing-extensions
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  cattrs,
+  click,
+  click-option-group,
+  fetchPypi,
+  hatchling,
+  jinja2,
+  pydantic,
+  pytestCheckHook,
+  pythonOlder,
+  tomli,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -27,13 +28,9 @@ buildPythonPackage rec {
     hash = "sha256-BuosfIlCgCD+h7eA/6/oE98zdURaT3eik+dysBpJR+Y=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
-  dependencies = lib.optionals (pythonOlder "3.11") [
-    tomli
-  ];
+  dependencies = lib.optionals (pythonOlder "3.11") [ tomli ];
 
   passthru.optional-dependencies = {
     all = [
@@ -44,25 +41,15 @@ buildPythonPackage rec {
       jinja2
       pydantic
     ];
-    attrs = [
-      attrs
-    ];
-    cattrs = [
-      cattrs
-    ];
-    click = [
-      click
-    ];
+    attrs = [ attrs ];
+    cattrs = [ cattrs ];
+    click = [ click ];
     option-groups = [
       click
       click-option-group
     ];
-    jinja = [
-      jinja2
-    ];
-    pydantic = [
-      pydantic
-    ];
+    jinja = [ jinja2 ];
+    pydantic = [ pydantic ];
   };
 
   nativeCheckInputs = [
@@ -70,9 +57,7 @@ buildPythonPackage rec {
     typing-extensions
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
-  pytestFlagsArray = [
-    "tests"
-  ];
+  pytestFlagsArray = [ "tests" ];
 
   disabledTests = [
     # AssertionError: assert [OptionInfo(p...
@@ -87,15 +72,13 @@ buildPythonPackage rec {
     "tests/test_onepassword.py"
   ];
 
-  pythonImportsCheck = [
-    "typed_settings"
-  ];
+  pythonImportsCheck = [ "typed_settings" ];
 
   meta = with lib; {
     description = "Typed settings based on attrs classes";
     homepage = "https://gitlab.com/sscherfke/typed-settings";
     changelog = "https://gitlab.com/sscherfke/typed-settings/-/blob/${version}/CHANGELOG.rst";
-    license = lib.licenses.mit;
+    license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
 }
