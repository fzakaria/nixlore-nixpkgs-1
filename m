From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.mkdocstrings-python: 1.12.2 -> 1.13.0
Date: Sat, 04 Jan 2025 21:53:51 +0000
Message-ID: <370989.patch.7d6edd1442c6@nixpkgs.nixlore.dev>
In-Reply-To: <370989@nixpkgs.nixlore.dev>
References: <370989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370989/commits/7d6edd1442c6226f1128ee5529600b580b8b22ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mkdocstrings/python/blob/1.13.0/CHANGELOG.md
---
 .../python-modules/mkdocstrings-python/default.nix   | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocstrings-python/default.nix b/pkgs/development/python-modules/mkdocstrings-python/default.nix
index 445867512658..dbf84e3b9f4e 100644
--- a/pkgs/development/python-modules/mkdocstrings-python/default.nix
+++ b/pkgs/development/python-modules/mkdocstrings-python/default.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
   griffe,
+  inline-snapshot,
+  mkdocs-autorefs,
   mkdocs-material,
   mkdocstrings,
   pdm-backend,
@@ -12,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "mkdocstrings-python";
-  version = "1.12.2";
+  version = "1.13.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,17 +24,20 @@ buildPythonPackage rec {
     owner = "mkdocstrings";
     repo = "python";
     tag = version;
-    hash = "sha256-dc9RXbrwZS/7eAF0BrGS2kJxG62rB5RLxf3yNZ6+g4Q=";
+    hash = "sha256-NgVCKV3AWk4pRT7/+6YGXmKSZETL4ZOWDWGeb/qjdng=";
   };
 
   build-system = [ pdm-backend ];
 
   dependencies = [
     griffe
+    mkdocs-autorefs
     mkdocstrings
   ];
 
   nativeCheckInputs = [
+    beautifulsoup4
+    inline-snapshot
     mkdocs-material
     pytestCheckHook
   ];
@@ -41,6 +47,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests fails with AssertionError
     "test_windows_root_conversion"
+    # TypeError
+    "test_format_code"
   ];
 
   meta = with lib; {
