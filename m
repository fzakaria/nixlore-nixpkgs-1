From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.recline: fix build by devendoring outdated argcomplete, switch to pyproject = true
Date: Thu, 06 Feb 2025 17:46:12 +0000
Message-ID: <379877.patch.d320749a134d@nixpkgs.nixlore.dev>
In-Reply-To: <379877@nixpkgs.nixlore.dev>
References: <379877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379877/commits/d320749a134d59daad46ef94acb647ae3a14e83d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recline/default.nix        | 16 +++++++-
 .../python-modules/recline/devendor.patch     | 38 +++++++++++++++++++
 2 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/recline/devendor.patch

diff --git a/pkgs/development/python-modules/recline/default.nix b/pkgs/development/python-modules/recline/default.nix
index 253a44f618ef..d7c3d896ee28 100644
--- a/pkgs/development/python-modules/recline/default.nix
+++ b/pkgs/development/python-modules/recline/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  argcomplete,
   buildPythonPackage,
   fetchFromGitHub,
   pudb,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "recline";
   version = "2024.7.1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NetApp";
@@ -19,7 +20,18 @@ buildPythonPackage rec {
     sha256 = "sha256-Qc4oofuhSZ2S5zuCY9Ce9ISldYI3MDUJXFc8VcXdLIU=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  patches = [
+    # based on https://github.com/NetApp/recline/pull/21
+    ./devendor.patch
+  ];
+
+  postPatch = ''
+    rm -r recline/vendor/argcomplete
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ argcomplete ];
 
   nativeCheckInputs = [
     pudb
diff --git a/pkgs/development/python-modules/recline/devendor.patch b/pkgs/development/python-modules/recline/devendor.patch
new file mode 100644
index 000000000000..de54e203d356
--- /dev/null
+++ b/pkgs/development/python-modules/recline/devendor.patch
@@ -0,0 +1,38 @@
+commit 6ea5c039671de2547249c36ca3e1fb51fc4a7e06
+Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
+Date:   Thu Feb 6 18:33:28 2025 +0100
+
+    Devendor argcomplete
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 5ac5cab..6b60188 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -21,6 +21,7 @@ packages = [
+ ]
+ 
+ [tool.poetry.dependencies]
++argcomplete = "*"
+ python = ">=3.9.0,<4"
+ windows-curses = {version = "^2.3.3", markers = "sys_platform == 'win32'"}
+ pyreadline3 = {version = "^3.4.1", markers = "sys_platform == 'win32'"}
+diff --git a/recline/repl/completer.py b/recline/repl/completer.py
+index ff35583..1a05ae3 100644
+--- a/recline/repl/completer.py
++++ b/recline/repl/completer.py
+@@ -5,6 +5,7 @@
+ as argument names and values.
+ """
+ 
++import argcomplete
+ import argparse
+ import re
+ import readline
+@@ -12,7 +13,6 @@
+ 
+ import recline
+ from recline.arg_types.recline_type import UniqueParam
+-from recline.vendor import argcomplete
+ 
+ 
+ def match_command_hook(substitution, matches, *_):
