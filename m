From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.unicorn: refactor
Date: Fri, 14 Feb 2025 02:37:17 +0000
Message-ID: <381926.patch.355ad3b1e189@nixpkgs.nixlore.dev>
In-Reply-To: <381926@nixpkgs.nixlore.dev>
References: <381926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381926/commits/355ad3b1e1891c6523c1e2b057666e1677618541
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicorn/default.nix        | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/unicorn/default.nix b/pkgs/development/python-modules/unicorn/default.nix
index b1b630c237da..1f0fba4be262 100644
--- a/pkgs/development/python-modules/unicorn/default.nix
+++ b/pkgs/development/python-modules/unicorn/default.nix
@@ -2,6 +2,9 @@
   lib,
   stdenv,
   buildPythonPackage,
+  capstone,
+  pytestCheckHook,
+  setuptools-scm,
   setuptools,
   unicorn,
 }:
@@ -32,17 +35,18 @@ buildPythonPackage rec {
       "macosx_11_0"
     ];
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  checkPhase = ''
-    runHook preCheck
+  nativeCheckInputs = [
+    capstone
+    pytestCheckHook
+  ];
 
-    mv unicorn unicorn.hidden
-    patchShebangs sample_*.py shellcode.py
-    sh -e sample_all.sh
-
-    runHook postCheck
-  '';
+  # this test does not appear to be intended as a pytest-style test
+  disabledTests = [ "test_i386" ];
 
   pythonImportsCheck = [ "unicorn" ];
 
