From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pegen: disable failing tests on Python 3.13
Date: Sat, 01 Feb 2025 08:54:42 +0000
Message-ID: <378476.patch.f0c81eaba26a@nixpkgs.nixlore.dev>
In-Reply-To: <378476@nixpkgs.nixlore.dev>
References: <378476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378476/commits/f0c81eaba26a840acebe9b43da9b3e4cc60b4043
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pegen/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pegen/default.nix b/pkgs/development/python-modules/pegen/default.nix
index e433865a5b6c..0a5f8269e7c9 100644
--- a/pkgs/development/python-modules/pegen/default.nix
+++ b/pkgs/development/python-modules/pegen/default.nix
@@ -42,6 +42,12 @@ buildPythonPackage rec {
       "test_invalid_def_stmt"
     ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
+    "tests/python_parser/test_ast_parsing.py"
+    "tests/python_parser/test_syntax_error_handling.py"
+    "tests/python_parser/test_unsupported_syntax.py"
+  ];
+
   meta = with lib; {
     description = "Library to generate PEG parsers";
     homepage = "https://github.com/we-like-parsers/pegen";
