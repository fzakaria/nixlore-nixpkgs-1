From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.textual-textarea: disable failing tests
Date: Sat, 12 Apr 2025 09:15:15 +0000
Message-ID: <398096.patch.5152f7222d6a@nixpkgs.nixlore.dev>
In-Reply-To: <398096@nixpkgs.nixlore.dev>
References: <398096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398096/commits/5152f7222d6ae311313eb7da8c512101ce9bf9b7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-textarea/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 712e4e36cdcc..9e6a02bf2c00 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -13,6 +13,7 @@
   # tests
   pytestCheckHook,
   pytest-asyncio,
+  tree-sitter-python,
 }:
 
 buildPythonPackage rec {
@@ -46,17 +47,27 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    tree-sitter-python
   ];
 
   pythonImportsCheck = [ "textual_textarea" ];
 
-  disabledTestPaths = [
+  pytestFlagsArray = [
+    # "--deselect=tests/functional_tests/test_comments.py::test_comments[sql--- ]"
+  ];
+
+  disabledTests = [
+    # Requires unpackaged tree-sitter-sql
+    #  textual.widgets._text_area.LanguageDoesNotExist
+    "test_comments"
+
+    # AssertionError: assert Selection(sta...), end=(0, 6)) == Selection(sta...), end=(1, 0))
     # https://github.com/tconbeer/textual-textarea/issues/296
-    "tests/functional_tests/test_textarea.py"
+    "test_keys"
   ];
 
   meta = {
-    description = "A text area (multi-line input) with syntax highlighting for Textual";
+    description = "Text area (multi-line input) with syntax highlighting for Textual";
     homepage = "https://github.com/tconbeer/textual-textarea";
     changelog = "https://github.com/tconbeer/textual-textarea/releases/tag/v${version}";
     license = lib.licenses.mit;
