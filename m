From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.pytools: add siphash24 support
Date: Sun, 02 Mar 2025 18:07:02 +0000
Message-ID: <386440.patch.8cb1bbd47d36@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440/commits/8cb1bbd47d36db0e18ddf64e44f5342e7a9ab2de
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytools/default.nix            | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pytools/default.nix b/pkgs/development/python-modules/pytools/default.nix
index af359bda26b2..def5b583843a 100644
--- a/pkgs/development/python-modules/pytools/default.nix
+++ b/pkgs/development/python-modules/pytools/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   pythonOlder,
   typing-extensions,
+  siphash24,
 }:
 
 buildPythonPackage rec {
@@ -31,10 +32,12 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     numpy = [ numpy ];
-    # siphash = [ siphash ];
+    siphash = [ siphash24 ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ optional-dependencies.siphash;
 
   pythonImportsCheck = [
     "pytools"
@@ -42,14 +45,6 @@ buildPythonPackage rec {
     "pytools.lex"
   ];
 
-  disabledTests = [
-    # siphash is not available
-    "test_class_hashing"
-    "test_dataclass_hashing"
-    "test_datetime_hashing"
-    "test_hash_function"
-  ];
-
   meta = {
     description = "Miscellaneous Python lifesavers";
     homepage = "https://github.com/inducer/pytools/";
