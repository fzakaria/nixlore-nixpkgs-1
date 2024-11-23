From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rich: 13.8.1 -> 13.9.4
Date: Sat, 23 Nov 2024 18:00:39 +0000
Message-ID: <358520.patch.04c719766afc@nixpkgs.nixlore.dev>
In-Reply-To: <358520@nixpkgs.nixlore.dev>
References: <358520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358520/commits/04c719766afc1053ba84f4fe55b5355952b6df6c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Textualize/rich/compare/refs/tags/v13.8.1...v13.9.4

Changelog: https://github.com/Textualize/rich/blob/v13.9.4/CHANGELOG.md
---
 .../python-modules/rich/default.nix           | 32 +++++--------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index 34913e526d78..7ba12b6311d9 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -18,7 +18,6 @@
   # tests
   attrs,
   pytestCheckHook,
-  setuptools,
   which,
 
   # for passthru.tests
@@ -30,24 +29,24 @@
 
 buildPythonPackage rec {
   pname = "rich";
-  version = "13.8.1";
-  format = "pyproject";
+  version = "13.9.4";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "Textualize";
-    repo = pname;
+    repo = "rich";
     rev = "refs/tags/v${version}";
-    hash = "sha256-k+a64GDGzRDprvJz7s9Sm4z8jDV5TZ+CZLMgXKXXonM=";
+    hash = "sha256-Zaop9zR+Sz9lMQjQP1ddJSid5jEmf0tQYuTeLuWNGA8=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     markdown-it-py
     pygments
-  ] ++ lib.optionals (pythonOlder "3.9") [ typing-extensions ];
+  ] ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
   optional-dependencies = {
     jupyter = [ ipywidgets ];
@@ -56,24 +55,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     attrs
     pytestCheckHook
-    setuptools
     which
   ];
 
-  disabledTests = [
-    # pygments 2.16 compat
-    # https://github.com/Textualize/rich/issues/3088
-    "test_card_render"
-    "test_markdown_render"
-    "test_markdown_render"
-    "test_python_render"
-    "test_python_render_simple"
-    "test_python_render_simple_passing_lexer_instance"
-    "test_python_render_indent_guides"
-    "test_option_no_wrap"
-    "test_syntax_highlight_ranges"
-  ];
-
   pythonImportsCheck = [ "rich" ];
 
   passthru.tests = {
