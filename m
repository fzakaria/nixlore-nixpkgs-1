From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.textual: enable tests by adding tree-sitter grammars
Date: Fri, 28 Mar 2025 11:59:26 +0000
Message-ID: <393988.patch.d33e4feabaf7@nixpkgs.nixlore.dev>
In-Reply-To: <393988@nixpkgs.nixlore.dev>
References: <393988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393988/commits/d33e4feabaf7b162e232d4675c65a0b4489d4a6d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/textual/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 2dcdda0f152b..194975af8b7b 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -23,6 +23,8 @@
   pytestCheckHook,
   syrupy,
   time-machine,
+  tree-sitter-python,
+  tree-sitter-markdown,
 }:
 
 buildPythonPackage rec {
@@ -63,6 +65,8 @@ buildPythonPackage rec {
     syrupy
     time-machine
     tree-sitter
+    tree-sitter-python
+    tree-sitter-markdown
   ];
 
   disabledTestPaths = [
@@ -75,16 +79,8 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Assertion issues
+    # Depends on textual-dev which we can't add as it depends on this package
     "test_textual_env_var"
-
-    # Requirements for tests are not quite ready
-    "test_register_language"
-
-    # Requires python bindings for tree-sitter languages
-    # https://github.com/Textualize/textual/issues/5449
-    "test_setting_unknown_language"
-    "test_update_highlight_query"
   ];
 
   # Some tests in groups require state from previous tests
