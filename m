From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nbqa: use versionCheckHook
Date: Sun, 22 Sep 2024 01:44:03 +0000
Message-ID: <343632.patch.23e6b80a0185@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632/commits/23e6b80a0185c9c9268f40adc58e23ca4ff0a4f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbqa/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
index 1c09784febbd..5d713cd058d0 100644
--- a/pkgs/by-name/nb/nbqa/package.nix
+++ b/pkgs/by-name/nb/nbqa/package.nix
@@ -6,9 +6,8 @@
   # optional-dependencies
   ruff,
 
-  # passthru
-  testers,
-  nbqa,
+  # tests
+  versionCheckHook,
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "nbqa";
@@ -68,7 +67,8 @@ python3.pkgs.buildPythonApplication rec {
       pytestCheckHook
       yapf
     ])
-    ++ lib.flatten (lib.attrValues optional-dependencies);
+    ++ lib.flatten (lib.attrValues optional-dependencies)
+    ++ [ versionCheckHook ];
 
   disabledTests = [
     # Test data not found
@@ -88,12 +88,6 @@ python3.pkgs.buildPythonApplication rec {
     "tests/test_include_exclude.py"
   ];
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = nbqa;
-    };
-  };
-
   meta = {
     homepage = "https://github.com/nbQA-dev/nbQA";
     changelog = "https://nbqa.readthedocs.io/en/latest/history.html";
