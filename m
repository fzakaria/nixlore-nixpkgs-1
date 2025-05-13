From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] python312Packages.dunamai: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:30 +0000
Message-ID: <406679.patch.d5a1e0f8e449@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/d5a1e0f8e4496fcb98b5dc280c57259c835468b8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dunamai/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
index 105302ca0d3a..e290ec330f0f 100644
--- a/pkgs/development/python-modules/dunamai/default.nix
+++ b/pkgs/development/python-modules/dunamai/default.nix
@@ -12,8 +12,8 @@
   # tests
   addBinToPathHook,
   gitMinimal,
+  gitSetupHook,
   pytestCheckHook,
-  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -32,16 +32,11 @@ buildPythonPackage rec {
 
   dependencies = [ packaging ];
 
-  preCheck = ''
-    git config --global user.email "nobody@example.com"
-    git config --global user.name "Nobody"
-  '';
-
   nativeCheckInputs = [
     addBinToPathHook
     gitMinimal
     pytestCheckHook
-    writableTmpDirAsHomeHook
+    gitSetupHook
   ];
 
   disabledTests = [
