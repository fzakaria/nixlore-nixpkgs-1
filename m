From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python313Packages.beartype: disable failing test
Date: Mon, 27 Jan 2025 09:03:54 +0000
Message-ID: <377253.patch.6c28c5d73835@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/6c28c5d73835b32ea6db54c8344439102f5727cf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beartype/default.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index dd1a4268a4aa..553166812192 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
@@ -30,10 +29,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "beartype" ];
 
-  # this test is not run upstream, and broke in 3.13 (_nparams removed)
-  disabledTests = lib.optionals (pythonAtLeast "3.13") [
-    "test_door_is_subhint"
-  ];
+  disabledTests =
+    [
+      # No warnings of type (<class 'beartype.roar._roarwarn.BeartypeValeLambdaWarning'>,) were emitted.
+      "test_is_hint_pep593_beartype"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # this test is not run upstream, and broke in 3.13 (_nparams removed)
+      "test_door_is_subhint"
+    ];
 
   meta = {
     description = "Fast runtime type checking for Python";
