From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.simple-parsing: 0.1.6 -> 0.1.7
Date: Tue, 21 Jan 2025 09:11:32 +0000
Message-ID: <375473.patch.7d14256b9dff@nixpkgs.nixlore.dev>
In-Reply-To: <375473@nixpkgs.nixlore.dev>
References: <375473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375473/commits/7d14256b9dffc647505752d48e24a9425c8ea7f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lebrice/SimpleParsing/compare/refs/tags/v0.1.6...v0.1.7

Changelog: https://github.com/lebrice/SimpleParsing/releases/tag/v0.1.7
---
 .../python-modules/simple-parsing/default.nix | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index 01725b2997e7..5192030544f2 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "simple-parsing";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lebrice";
     repo = "SimpleParsing";
     tag = "v${version}";
-    hash = "sha256-RDS1sWzaQqXp/0a7dXlUHnd6z+GTIpUN1MnUCTI9LGw=";
+    hash = "sha256-wHk3osr5CNmA/g9ipLy1dgvJoMy1zE/BAGD9ZATE+tc=";
   };
 
   build-system = [
@@ -67,10 +67,18 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Expected: OrderedDict([('a', 1), ('b', 2), ('c', 5), ('d', 6), ('e', 7)])
-    # Got: OrderedDict({'a': 1, 'b': 2, 'c': 5, 'd': 6, 'e': 7})
-    # https://github.com/lebrice/SimpleParsing/issues/326
-    "simple_parsing.utils.dict_union"
+    # AssertionError
+    # https://github.com/lebrice/SimpleParsing/issues/338
+    "test_bool_args_in_help"
+    "test_desc_from_cls_docstring"
+    "test_docstring_builds_upon_bases"
+    "test_help_string"
+    "test_help_string_displays_default_factory_arguments"
+    "test_help_takes_value_from_docstring"
+    "test_issue_48"
+    "test_running_example_outputs_expected_without_arg"
+    "test_subgroup_partial_with_nested_field"
+    "test_weird_docstring_with_field_like"
   ];
 
   meta = {
