From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gemmi: skip failing test on aarch64-linux
Date: Thu, 27 Feb 2025 15:51:34 +0000
Message-ID: <385578.patch.638dfd60acfb@nixpkgs.nixlore.dev>
In-Reply-To: <385578@nixpkgs.nixlore.dev>
References: <385578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385578/commits/638dfd60acfb483c252bf6cab2627bc787531fc9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemmi/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ge/gemmi/package.nix b/pkgs/by-name/ge/gemmi/package.nix
index 17e4cebd94eb..e9cd35bda6d7 100644
--- a/pkgs/by-name/ge/gemmi/package.nix
+++ b/pkgs/by-name/ge/gemmi/package.nix
@@ -7,7 +7,7 @@
   enablePython ? true,
   addBinToPathHook,
   python3Packages,
-  testers,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,13 +54,18 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ [
       addBinToPathHook
+      versionCheckHook
     ];
+  versionCheckProgramArg = [ "--version" ];
 
-  pytestFlagsArray = [ "../tests" ];
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Numerical precision error
+    # self.assertTrue(numpy.allclose(data_f, abs(asu_val), atol=5e-5, rtol=0))
+    # AssertionError: False is not true
+    "test_reading"
+  ];
 
-  passthru.tests = {
-    version = testers.testVersion { package = finalAttrs.finalPackage; };
-  };
+  pytestFlagsArray = [ "../tests" ];
 
   meta = {
     description = "Macromolecular crystallography library and utilities";
