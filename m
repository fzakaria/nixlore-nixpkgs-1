From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.cached-property: 1.5.2 -> 2.0.1
Date: Thu, 21 Nov 2024 10:54:16 +0000
Message-ID: <357869.patch.73bf44ceb684@nixpkgs.nixlore.dev>
In-Reply-To: <357869@nixpkgs.nixlore.dev>
References: <357869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357869/commits/73bf44ceb684d6f8e528dd70a3633471db703a1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydanny/cached-property/compare/refs/tags/1.5.2...2.0.1

Changelog: https://github.com/pydanny/cached-property/releases/tag/2.0.1
---
 .../cached-property/default.nix               | 27 +++++++------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/cached-property/default.nix b/pkgs/development/python-modules/cached-property/default.nix
index aab264724162..247d1ce50ceb 100644
--- a/pkgs/development/python-modules/cached-property/default.nix
+++ b/pkgs/development/python-modules/cached-property/default.nix
@@ -2,38 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  pytestCheckHook,
   freezegun,
+  pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cached-property";
-  version = "1.5.2";
-  format = "setuptools";
+  version = "2.0.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pydanny";
-    repo = pname;
+    repo = "cached-property";
     rev = "refs/tags/${version}";
-    hash = "sha256-DGI8FaEjFd2bDeBDKcA0zDCE+5I6meapVNZgycE1gzs=";
+    hash = "sha256-sOThFJs18DR9aBgIpqkORU4iRmhCVKehyM3DLYUt/Wc=";
   };
 
-  patches = [
-    # Don't use asyncio.coroutine if it's not available, https://github.com/pydanny/cached-property/pull/267
-    (fetchpatch {
-      name = "asyncio-coroutine.patch";
-      url = "https://github.com/pydanny/cached-property/commit/297031687679762849dedeaf24aa3a19116f095b.patch";
-      hash = "sha256-qolrUdaX7db4hE125Lt9ICmPNYsD/uBmQrdO4q5NG3c=";
-    })
-  ];
+  build-system = [ setuptools ];
 
-  checkInputs = [
-    pytestCheckHook
+  nativeCheckInputs = [
     freezegun
+    pytestCheckHook
   ];
 
   disabledTests = [
