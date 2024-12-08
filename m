From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/45] python312Packages.uiprotect: 6.4.0 -> 6.6.5
Date: Sun, 08 Dec 2024 16:08:04 +0000
Message-ID: <363268.patch.c850c55e8ac6@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/c850c55e8ac65e5d89706bdfcef95d5785338a76
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uilibs/uiprotect/blob/refs/tags/v6.6.5/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 9278ad563162..c20c2b2a624a 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "6.4.0";
+  version = "6.6.5";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     owner = "uilibs";
     repo = "uiprotect";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+BHxcwQhx4lOqS0ATk1PjLbyTu7xQakM3HMrydXeGUc=";
+    hash = "sha256-ZohQTXOLc2E0vfD21IUh6ECTfbAd2SZOg/73lk/UMO0=";
   };
 
   build-system = [ poetry-core ];
@@ -97,6 +97,11 @@ buildPythonPackage rec {
     "test_bootstrap"
   ];
 
+  disabledTestPaths = [
+    # hangs the test suite
+    "tests/test_api_ws.py"
+  ];
+
   pythonImportsCheck = [ "uiprotect" ];
 
   meta = with lib; {
