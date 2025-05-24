From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.inline-snapshot: 0.21.3 -> 0.23.0
Date: Sat, 24 May 2025 01:39:57 +0000
Message-ID: <410371.patch.8c89e993c326@nixpkgs.nixlore.dev>
In-Reply-To: <410371@nixpkgs.nixlore.dev>
References: <410371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410371/commits/8c89e993c326e4eec2ce636625bffa768f69f0a5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/15r10nk/inline-snapshot/blob/0.23.0/CHANGELOG.md
---
 .../inline-snapshot/default.nix               | 27 +++++++------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index ed97e48bc1db..70919efda6b9 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -3,7 +3,6 @@
   asttokens,
   black,
   buildPythonPackage,
-  click,
   dirty-equals,
   executing,
   fetchFromGitHub,
@@ -21,22 +20,18 @@
   rich,
   time-machine,
   toml,
-  types-toml,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "inline-snapshot";
-  version = "0.21.3";
+  version = "0.23.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "15r10nk";
     repo = "inline-snapshot";
     tag = version;
-    hash = "sha256-ll2wSSTr2QEUXE5liYw+JhcYsTEcJCWWTFXRagd6fCw=";
+    hash = "sha256-UiVxG9W1lwvvoflVey4250iL8gL8Tm41LBo0ab0tTqk=";
   };
 
   build-system = [ hatchling ];
@@ -44,19 +39,15 @@ buildPythonPackage rec {
   dependencies =
     [
       asttokens
-      black
-      click
       executing
       rich
-      typing-extensions
+      toml
     ]
     ++ lib.optionals (pythonOlder "3.11") [
-      types-toml
       toml
     ];
 
   nativeCheckInputs = [
-    dirty-equals
     freezegun
     hypothesis
     pydantic
@@ -67,7 +58,12 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
     time-machine
-  ];
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  optional-dependencies = {
+    black = [ black ];
+    dirty-equals = [ dirty-equals ];
+  };
 
   pythonImportsCheck = [ "inline_snapshot" ];
 
@@ -76,11 +72,6 @@ buildPythonPackage rec {
     "tests/test_typing.py"
   ];
 
-  disabledTests = [
-    # Tests for precise formatting
-    "test_empty_sub_snapshot"
-  ];
-
   meta = with lib; {
     description = "Create and update inline snapshots in Python tests";
     homepage = "https://github.com/15r10nk/inline-snapshot/";
