From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.binsync: 5.2.0 -> 5.3.0
Date: Thu, 27 Mar 2025 06:59:19 +0000
Message-ID: <393627.patch.53b13901c372@nixpkgs.nixlore.dev>
In-Reply-To: <393627@nixpkgs.nixlore.dev>
References: <393627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393627/commits/53b13901c3728f0c386e5a3cc916e5db3c3a4058
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/binsync/binsync/compare/refs/tags/v5.2.0...v5.3.0

Changelog: https://github.com/binsync/binsync/releases/tag/v5.3.0
---
 .../python-modules/binsync/default.nix          | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
index ad2a5795e386..0a6e052214a7 100644
--- a/pkgs/development/python-modules/binsync/default.nix
+++ b/pkgs/development/python-modules/binsync/default.nix
@@ -2,32 +2,30 @@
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
   pname = "binsync";
-  version = "5.2.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "binsync";
     tag = "v${version}";
-    hash = "sha256-kwwFwCy02nidSQamexyqq3fByjQCJMIrW9jPPTdqL6c=";
+    hash = "sha256-f0pPuNTrZ5+iuJgtxLXJF89C9hKXwplhBA/olyhfsQ4=";
   };
 
   build-system = [ setuptools ];
@@ -47,8 +45,6 @@ buildPythonPackage rec {
     ghidra = [ pyside6 ];
   };
 
-  doCheck = true;
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-qt
@@ -56,7 +52,8 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    "tests/test_angr_gui.py" # tries to import angrmanagement
+    # Test tries to import angrmanagement
+    "tests/test_angr_gui.py"
   ];
 
   pythonImportsCheck = [ "binsync" ];
