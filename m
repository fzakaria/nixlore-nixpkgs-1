From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 07:23:31 +0000
Message-ID: <388904.patch.3a3bc815572f@nixpkgs.nixlore.dev>
In-Reply-To: <388904@nixpkgs.nixlore.dev>
References: <388904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388904/commits/3a3bc815572f9030cf4ba8228b5d1e7e22799e35
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Textualize/textual/compare/refs/tags/v1.0.0...v2.1.2

Changelog: https://github.com/Textualize/textual/releases/tag/v2.1.2
---
 .../python-modules/textual/default.nix        | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 288d4d1e297f..b24938d898e7 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -23,19 +23,18 @@
   pytestCheckHook,
   syrupy,
   time-machine,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "textual";
-  version = "1.0.0";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Textualize";
     repo = "textual";
     tag = "v${version}";
-    hash = "sha256-3pNUDkkq9X3W9DdWp4M4h4ddHN+GzUxLCFNJJdAtRJM=";
+    hash = "sha256-VKo1idLu5sYGtuK8yZzVE6QrrMOciYIesbGVlqzNjfk=";
   };
 
   build-system = [ poetry-core ];
@@ -75,28 +74,18 @@ buildPythonPackage rec {
     "tests/test_focus.py"
   ];
 
-  disabledTests =
-    [
-      # Assertion issues
-      "test_textual_env_var"
+  disabledTests = [
+    # Assertion issues
+    "test_textual_env_var"
 
-      # Requirements for tests are not quite ready
-      "test_register_language"
+    # Requirements for tests are not quite ready
+    "test_register_language"
 
-      # Requires python bindings for tree-sitter languages
-      # https://github.com/Textualize/textual/issues/5449
-      "test_setting_unknown_language"
-      "test_update_highlight_query"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.13") [
-      # https://github.com/Textualize/textual/issues/5327
-      "test_cursor_page_up"
-      "test_cursor_page_down"
-    ];
-
-  # Some tests in groups require state from previous tests
-  # See https://github.com/Textualize/textual/issues/4924#issuecomment-2304889067
-  pytestFlagsArray = [ "--dist=loadgroup" ];
+    # Requires python bindings for tree-sitter languages
+    # https://github.com/Textualize/textual/issues/5449
+    "test_setting_unknown_language"
+    "test_update_highlight_query"
+  ];
 
   pythonImportsCheck = [ "textual" ];
 
