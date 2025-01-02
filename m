From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 02:14:37 +0000
Message-ID: <370103.patch.34ba1df71353@nixpkgs.nixlore.dev>
In-Reply-To: <370103@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103/commits/34ba1df71353de1307acb50a8364571d92d3275f
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-fastdatatable/default.nix         |  4 +--
 .../textual-textarea/default.nix              |  4 +--
 .../python-modules/textual/default.nix        | 29 +++++++++++++------
 3 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/textual-fastdatatable/default.nix b/pkgs/development/python-modules/textual-fastdatatable/default.nix
index d9827de19bdb..a063f5dbe665 100644
--- a/pkgs/development/python-modules/textual-fastdatatable/default.nix
+++ b/pkgs/development/python-modules/textual-fastdatatable/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "textual-fastdatatable";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "tconbeer";
     repo = "textual-fastdatatable";
     tag = "v${version}";
-    hash = "sha256-r1evN69etFn21TkXPLuAh1OxIsurDDyPyYOKQR5uUos=";
+    hash = "sha256-Jz0ujO/nAnn15t8/OFOzZTpVBXNYsfVhxmYdGC39PpM=";
   };
 
   build-system = [ poetry-core ];
diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 44ea52170e23..7415cf0588ec 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "textual-textarea";
-  version = "0.14.4";
+  version = "0.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "tconbeer";
     repo = "textual-textarea";
     tag = "v${version}";
-    hash = "sha256-tmbSCU1VgxR9aXG22UVpweD71dVmhKSRBTDm1Gf33jM=";
+    hash = "sha256-aaeXgD6RMQ3tlK5H/2lk3ueTyA3yYjHrYL51w/1tvSI=";
   };
 
   build-system = [ poetry-core ];
diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 919bd6fbf682..0bcc0d1f5a08 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -9,6 +9,7 @@
   pytest-aiohttp,
   pytest-xdist,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   rich,
   syrupy,
@@ -20,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "textual";
-  version = "0.86.1";
+  version = "1.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +30,7 @@ buildPythonPackage rec {
     owner = "Textualize";
     repo = "textual";
     tag = "v${version}";
-    hash = "sha256-5msCFv79nAmoaP9gZxV3DXMLTyVlSFb+qyA5jHWwc50=";
+    hash = "sha256-3pNUDkkq9X3W9DdWp4M4h4ddHN+GzUxLCFNJJdAtRJM=";
   };
 
   build-system = [ poetry-core ];
@@ -65,14 +66,24 @@ buildPythonPackage rec {
     "tests/snapshot_tests/test_snapshots.py"
   ];
 
-  disabledTests = [
-    # Assertion issues
-    "test_textual_env_var"
+  disabledTests =
+    [
+      # Assertion issues
+      "test_textual_env_var"
 
-    # Requirements for tests are not quite ready
-    "test_register_language"
-    "test_language_binary_missing"
-  ];
+      # Requirements for tests are not quite ready
+      "test_register_language"
+
+      # Requires python bindings for tree-sitter languages
+      # https://github.com/Textualize/textual/issues/5449
+      "test_setting_unknown_language"
+      "test_update_highlight_query"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/Textualize/textual/issues/5327
+      "test_cursor_page_up"
+      "test_cursor_page_down"
+    ];
 
   # Some tests in groups require state from previous tests
   # See https://github.com/Textualize/textual/issues/4924#issuecomment-2304889067
