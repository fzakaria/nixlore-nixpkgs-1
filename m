From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beancount: refactor
Date: Fri, 05 Jul 2024 13:11:18 +0000
Message-ID: <324813.patch.39921962a5ac@nixpkgs.nixlore.dev>
In-Reply-To: <324813@nixpkgs.nixlore.dev>
References: <324813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324813/commits/39921962a5ac2dad1733cd750ff32a47a2a455f6
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/beancount/beancount/releases/tag/3.0.0
---
 .../python-modules/beancount/default.nix      | 66 ++++++++++---------
 .../beancount/subprocess_python.patch         | 13 ++++
 2 files changed, 47 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/python-modules/beancount/subprocess_python.patch

diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
index b0e9c97c5d1a..a6110a096bd2 100644
--- a/pkgs/development/python-modules/beancount/default.nix
+++ b/pkgs/development/python-modules/beancount/default.nix
@@ -2,19 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
-  beautifulsoup4,
-  bottle,
-  chardet,
+  click,
+  gnupg,
   python-dateutil,
-  google-api-python-client,
-  google-auth-oauthlib,
-  lxml,
-  oauth2client,
-  ply,
-  pytest,
-  python-magic,
-  requests,
+  pythonOlder,
+  pytestCheckHook,
+  regex,
 }:
 
 buildPythonPackage rec {
@@ -22,34 +15,43 @@ buildPythonPackage rec {
   format = "setuptools";
   pname = "beancount";
 
-  disabled = !isPy3k;
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-z2aGhpx+o+78CU7hPthmv196K7DGHk1PXfPjX4Rs/98=";
   };
 
-  # Tests require files not included in the PyPI archive.
-  doCheck = false;
+  patches = [
+    ./subprocess_python.patch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    gnupg
+  ];
+
+  disabledTests = [
+    "test_hash_parser_source_files" # AssertionError: False is not true
+    "test_export_basic" # ValueError: Failed to find the root directory.
+    "test_example_files" # ValueError: Failed to find the root directory.
+    # for all tests below: AssertionError 2 != 0
+    "test_linked_explicit_link"
+    "test_linked_lineno_only"
+    "test_linked_multiple_files"
+  ];
+
+  preCheck = ''
+    cd $out
+  '';
 
-  propagatedBuildInputs = [
-    beautifulsoup4
-    bottle
-    chardet
+  dependencies = [
+    click
     python-dateutil
-    google-api-python-client
-    google-auth-oauthlib
-    lxml
-    oauth2client
-    ply
-    python-magic
-    requests
-    # pytest really is a runtime dependency
-    # https://github.com/beancount/beancount/blob/v2/setup.py#L81-L82
-    pytest
+    regex
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/beancount/beancount";
     description = "Double-entry bookkeeping computer language";
     longDescription = ''
@@ -57,7 +59,7 @@ buildPythonPackage rec {
       financial transaction records in a text file, read them in memory,
       generate a variety of reports from them, and provides a web interface.
     '';
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ bhipple ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/beancount/subprocess_python.patch b/pkgs/development/python-modules/beancount/subprocess_python.patch
new file mode 100644
index 000000000000..da8955e2ef0d
--- /dev/null
+++ b/pkgs/development/python-modules/beancount/subprocess_python.patch
@@ -0,0 +1,13 @@
+diff --git a/beancount/tools/treeify_test.py b/beancount/tools/treeify_test.py
+index 851e7692..65f35916 100644
+--- a/beancount/tools/treeify_test.py
++++ b/beancount/tools/treeify_test.py
+@@ -20,7 +20,7 @@ def treeify(string, options=None):
+     Returns:
+       The treeified string.
+     """
+-    pipe = subprocess.Popen([PROGRAM] + (options or []),
++    pipe = subprocess.Popen(["python", PROGRAM] + (options or []),
+                             shell=False,
+                             stdin=subprocess.PIPE,
+                             stdout=subprocess.PIPE,
