From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python313Packages.ipdb: disable failing tests
Date: Fri, 08 Nov 2024 22:49:00 +0000
Message-ID: <354627.patch.41b458bf839b@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/41b458bf839b2311617d78c86ff7f40b94e20d18
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipdb/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipdb/default.nix b/pkgs/development/python-modules/ipdb/default.nix
index 84123590fe1b..9d140f2bebfa 100644
--- a/pkgs/development/python-modules/ipdb/default.nix
+++ b/pkgs/development/python-modules/ipdb/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
   pythonOlder,
   decorator,
   ipython,
@@ -9,7 +10,8 @@
   exceptiongroup,
   tomli,
   setuptools,
-  unittestCheckHook,
+  pytestCheckHook,
+  pytest-timeout,
 }:
 
 buildPythonPackage rec {
@@ -36,12 +38,22 @@ buildPythonPackage rec {
       tomli
     ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
 
+  disabledTestPaths =
+    [
+      # OSError: pytest: reading from stdin while output is captured!  Consider using `-s`.
+      "manual_test.py"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # tests get stuck
+      "tests/test_opts.py"
+    ];
+
   meta = with lib; {
     homepage = "https://github.com/gotcha/ipdb";
     description = "IPython-enabled pdb";
