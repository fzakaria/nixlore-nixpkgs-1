From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.http-parser: fix build for python3.12 (use of deprecated module)
Date: Sun, 12 May 2024 17:33:14 +0000
Message-ID: <311123.patch.e6391b286815@nixpkgs.nixlore.dev>
In-Reply-To: <311123@nixpkgs.nixlore.dev>
References: <311123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311123/commits/e6391b286815efdfea7d0e9a770c1da97acf5014
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/http-parser/default.nix    |  5 +++
 .../http-parser/imp-importlib.diff            | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/http-parser/imp-importlib.diff

diff --git a/pkgs/development/python-modules/http-parser/default.nix b/pkgs/development/python-modules/http-parser/default.nix
index 05cd4397dbf9..57710e6743b0 100644
--- a/pkgs/development/python-modules/http-parser/default.nix
+++ b/pkgs/development/python-modules/http-parser/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
     "http_parser"
   ];
 
+  # The imp module is deprecated since version 3.4, and was removed in 3.12
+  # https://docs.python.org/3.11/library/imp.html
+  # Fix from: https://github.com/benoitc/http-parser/pull/101/
+  patches = [ ./imp-importlib.diff ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/http-parser/imp-importlib.diff b/pkgs/development/python-modules/http-parser/imp-importlib.diff
new file mode 100644
index 000000000000..e8b166a9c099
--- /dev/null
+++ b/pkgs/development/python-modules/http-parser/imp-importlib.diff
@@ -0,0 +1,31 @@
+diff --git a/setup.py b/setup.py
+index 5c3f768..04de1d0 100644
+--- a/setup.py
++++ b/setup.py
+@@ -9,7 +9,8 @@ from distutils.errors import CCompilerError, DistutilsExecError, \
+ from distutils.command.build_ext import build_ext
+ from distutils.command.sdist import sdist as _sdist
+ import glob
+-from imp import load_source
++import importlib.machinery
++import importlib.util
+ import io
+ import os
+ import shutil
+@@ -28,6 +29,16 @@ if sys.platform == 'win32' and sys.version_info > (2, 6):
+    # find the compiler
+    ext_errors += (IOError,)
+ 
++
++def load_source(modname, filename):
++    loader = importlib.machinery.SourceFileLoader(modname, filename)
++    spec = importlib.util.spec_from_file_location(
++        modname, filename, loader=loader)
++    module = importlib.util.module_from_spec(spec)
++    loader.exec_module(module)
++    return module
++
++
+ http_parser = load_source("http_parser", os.path.join("http_parser",
+         "__init__.py"))
+ 
