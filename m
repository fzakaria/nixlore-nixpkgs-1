From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.textual-textarea: fix build with textual 3.0.0
Date: Fri, 28 Mar 2025 11:59:28 +0000
Message-ID: <393988.patch.7ae028bfa755@nixpkgs.nixlore.dev>
In-Reply-To: <393988@nixpkgs.nixlore.dev>
References: <393988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393988/commits/7ae028bfa7557afeb757ba805d1bd2d84c52c9db
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-textarea/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 712e4e36cdcc..038c1a5aabae 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -13,6 +13,7 @@
   # tests
   pytestCheckHook,
   pytest-asyncio,
+  tree-sitter-python,
 }:
 
 buildPythonPackage rec {
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    tree-sitter-python
   ];
 
   pythonImportsCheck = [ "textual_textarea" ];
@@ -55,6 +57,11 @@ buildPythonPackage rec {
     "tests/functional_tests/test_textarea.py"
   ];
 
+  disabledTests = [
+    # requires tree-sitter-sql dependency
+    "test_comments[sql--- ]"
+  ];
+
   meta = {
     description = "A text area (multi-line input) with syntax highlighting for Textual";
     homepage = "https://github.com/tconbeer/textual-textarea";
