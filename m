From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.textual-textarea: unskip test_comments
Date: Tue, 24 Jun 2025 16:59:17 +0000
Message-ID: <419628.patch.2267d2b1d87c@nixpkgs.nixlore.dev>
In-Reply-To: <419628@nixpkgs.nixlore.dev>
References: <419628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419628/commits/2267d2b1d87c39ccf1668c7af9a4c84a77201dbe
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-textarea/default.nix        | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 9e6a02bf2c00..e136dab4f313 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   pytest-asyncio,
   tree-sitter-python,
+  tree-sitter-sql,
 }:
 
 buildPythonPackage rec {
@@ -48,19 +49,12 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-asyncio
     tree-sitter-python
+    tree-sitter-sql
   ];
 
   pythonImportsCheck = [ "textual_textarea" ];
 
-  pytestFlagsArray = [
-    # "--deselect=tests/functional_tests/test_comments.py::test_comments[sql--- ]"
-  ];
-
   disabledTests = [
-    # Requires unpackaged tree-sitter-sql
-    #  textual.widgets._text_area.LanguageDoesNotExist
-    "test_comments"
-
     # AssertionError: assert Selection(sta...), end=(0, 6)) == Selection(sta...), end=(1, 0))
     # https://github.com/tconbeer/textual-textarea/issues/296
     "test_keys"
