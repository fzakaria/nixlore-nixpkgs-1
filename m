From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ipwhois: 1.2.0 -> 1.3.0
Date: Thu, 17 Oct 2024 21:35:59 +0000
Message-ID: <349386.patch.12ca43ae1ec5@nixpkgs.nixlore.dev>
In-Reply-To: <349386@nixpkgs.nixlore.dev>
References: <349386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349386/commits/12ca43ae1ec5c28ef997ee7132b3b3aa4d1599ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/secynic/ipwhois/compare/refs/tags/v1.2.0...v1.3.0

Changelog: https://github.com/secynic/ipwhois/blob/v1.3.0/CHANGES.rst
---
 .../python-modules/ipwhois/default.nix        | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/ipwhois/default.nix b/pkgs/development/python-modules/ipwhois/default.nix
index ea8fa078833d..abdcb10e9eb2 100644
--- a/pkgs/development/python-modules/ipwhois/default.nix
+++ b/pkgs/development/python-modules/ipwhois/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  defusedxml,
   dnspython,
   fetchFromGitHub,
   fetchpatch,
@@ -14,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "ipwhois";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,27 +24,19 @@ buildPythonPackage rec {
     owner = "secynic";
     repo = "ipwhois";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2CfRRHlIIaycUtzKeMBKi6pVPeBCb1nW3/1hoxQU1YM=";
+    hash = "sha256-PY3SUPELcCvS/o5kfko4OD1BlTc9DnyqfkSFuzcAOSY=";
   };
 
-  patches = [
-    # Use assertEqual instead of assertEquals, https://github.com/secynic/ipwhois/pull/316
-    (fetchpatch {
-      name = "assert-equal.patch";
-      url = "https://github.com/secynic/ipwhois/commit/fce2761354af99bc169e6cd08057e838fcc40f75.patch";
-      hash = "sha256-7Ic4xWTAmklk6MvnZ/WsH9SW/4D9EG/jFKt5Wi89Xtc=";
-    })
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonRelaxDeps = [ "dnspython" ];
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ dnspython ];
+  dependencies = [
+    defusedxml
+    dnspython
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
