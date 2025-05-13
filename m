From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] python312Packages.nbdime: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:31 +0000
Message-ID: <406679.patch.6601441f1772@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/6601441f17721863e7900ae358a9eb5bb6c0d352
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbdime/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index 61f420899a2d..2ebe876fc114 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -21,10 +21,10 @@
   tornado,
 
   # tests
-  gitMinimal,
   pytest-tornado,
   pytestCheckHook,
-  writableTmpDirAsHomeHook,
+  gitSetupHook,
+  gitMinimal,
 }:
 
 buildPythonPackage rec {
@@ -56,10 +56,10 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    gitMinimal
     pytest-tornado
     pytestCheckHook
-    writableTmpDirAsHomeHook
+    gitSetupHook
+    gitMinimal
   ];
 
   disabledTests =
@@ -81,11 +81,6 @@ buildPythonPackage rec {
       "test_locate_gitattributes_syste"
     ];
 
-  preCheck = ''
-    git config --global user.email "janedoe@example.com"
-    git config --global user.name "Jane Doe"
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "nbdime" ];
