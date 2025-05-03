From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.devtools: fix build
Date: Sat, 03 May 2025 23:34:29 +0000
Message-ID: <404022.patch.0d6c1a271b88@nixpkgs.nixlore.dev>
In-Reply-To: <404022@nixpkgs.nixlore.dev>
References: <404022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404022/commits/0d6c1a271b888ab4333029217e639ba9d425f841
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devtools/default.nix       |  5 +++
 .../devtools/fix-test-ast-expr.patch          | 44 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/devtools/fix-test-ast-expr.patch

diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
index f9f97f51325c..c29b405339b4 100644
--- a/pkgs/development/python-modules/devtools/default.nix
+++ b/pkgs/development/python-modules/devtools/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-1HFbNswdKa/9cQX0Gf6lLW1V5Kt/N4X6/5kQDdzp1Wo=";
   };
 
+  patches = [
+    # https://github.com/samuelcolvin/python-devtools/pull/166
+    ./fix-test-ast-expr.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'asttokens>=2.0.0,<3.0.0' 'asttokens>=2.0.0' \
diff --git a/pkgs/development/python-modules/devtools/fix-test-ast-expr.patch b/pkgs/development/python-modules/devtools/fix-test-ast-expr.patch
new file mode 100644
index 000000000000..d9f003c6bf26
--- /dev/null
+++ b/pkgs/development/python-modules/devtools/fix-test-ast-expr.patch
@@ -0,0 +1,44 @@
+From 7a95b33f8fe9b2d426c2680291ccbae2e973faa0 Mon Sep 17 00:00:00 2001
+From: Tom Hunze <dev@thunze.de>
+Date: Sun, 4 May 2025 00:49:57 +0200
+Subject: [PATCH] Fix `test_ast_expr` for Python 3.13
+
+---
+ tests/test_prettier.py | 17 +++++++++++++++++
+ 1 file changed, 17 insertions(+)
+
+diff --git a/tests/test_prettier.py b/tests/test_prettier.py
+index 298dc58..0f24756 100644
+--- a/tests/test_prettier.py
++++ b/tests/test_prettier.py
+@@ -486,6 +486,7 @@ class User(SQLAlchemyBase):
+ 
+ 
+ @pytest.mark.skipif(sys.version_info < (3, 9), reason='no indent on older versions')
++@pytest.mark.skipif(sys.version_info >= (3, 13), reason='show_empty=False on newer versions')
+ def test_ast_expr():
+     assert pformat(ast.parse('print(1, 2, round(3))', mode='eval')) == (
+         "Expression("
+@@ -503,6 +504,22 @@ def test_ast_expr():
+     )
+ 
+ 
++@pytest.mark.skipif(sys.version_info < (3, 13), reason='no show_empty on older versions')
++def test_ast_expr_show_empty():
++    assert pformat(ast.parse('print(1, 2, round(3))', mode='eval')) == (
++        "Expression("
++        "\n    body=Call("
++        "\n        func=Name(id='print', ctx=Load()),"
++        "\n        args=["
++        "\n            Constant(value=1),"
++        "\n            Constant(value=2),"
++        "\n            Call("
++        "\n                func=Name(id='round', ctx=Load()),"
++        "\n                args=["
++        "\n                    Constant(value=3)])]))"
++    )
++
++
+ @pytest.mark.skipif(sys.version_info < (3, 9), reason='no indent on older versions')
+ def test_ast_module():
+     assert pformat(ast.parse('print(1, 2, round(3))')).startswith('Module(\n    body=[')
