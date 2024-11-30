From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python313Packages.binsync: refactor
Date: Sat, 30 Nov 2024 05:46:08 +0000
Message-ID: <360310.patch.61d332d984b5@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310/commits/61d332d984b5d6fd016f717caf53ccce05477800
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/binsync/default.nix          | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
index 8b3aaa6767a6..fe6ff5e21797 100644
--- a/pkgs/development/python-modules/binsync/default.nix
+++ b/pkgs/development/python-modules/binsync/default.nix
@@ -2,20 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
   filelock,
   gitpython,
   libbs,
   prompt-toolkit,
   pycparser,
+  pyside6,
+  pytest-qt,
   pytestCheckHook,
+  setuptools,
   sortedcontainers,
   toml,
   tqdm,
-  pyside6,
-  flake8,
-  pytest,
-  pytest-qt,
 }:
 
 buildPythonPackage rec {
@@ -47,16 +45,15 @@ buildPythonPackage rec {
     ghidra = [ pyside6 ];
   };
 
-  doCheck = true;
-
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-qt
     pyside6
+    pytest-qt
+    pytestCheckHook
   ];
 
   disabledTestPaths = [
-    "tests/test_angr_gui.py" # tries to import angrmanagement
+    # Test tries to import angrmanagement
+    "tests/test_angr_gui.py"
   ];
 
   pythonImportsCheck = [ "binsync" ];
