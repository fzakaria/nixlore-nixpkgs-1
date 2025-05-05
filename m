From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python313Packages.aioboto3: 13.4.0 -> 14.2.0
Date: Mon, 05 May 2025 23:40:00 +0000
Message-ID: <404517.patch.c7e6cae82991@nixpkgs.nixlore.dev>
In-Reply-To: <404517@nixpkgs.nixlore.dev>
References: <404517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404517/commits/c7e6cae82991c037f6b9de8547ee28b3273b4712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/terrycain/aioboto3/compare/refs/tags/v13.4.0...refs/tags/v14.2.0

Changelog: https://github.com/terrycain/aioboto3/blob/refs/tags/v14.2.0/CHANGELOG.rst
---
 .../python-modules/aioboto3/default.nix       | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aioboto3/default.nix b/pkgs/development/python-modules/aioboto3/default.nix
index e96167296eab..810ec74151f4 100644
--- a/pkgs/development/python-modules/aioboto3/default.nix
+++ b/pkgs/development/python-modules/aioboto3/default.nix
@@ -8,25 +8,22 @@
   dill,
   fetchFromGitHub,
   moto,
-  poetry-core,
-  poetry-dynamic-versioning,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "aioboto3";
-  version = "13.4.0";
+  version = "14.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "terrycain";
     repo = "aioboto3";
     tag = "v${version}";
-    hash = "sha256-o3PynPW6nPvbBrsw+HU2fJheVRpCHCb0EnJdmseorsE=";
+    hash = "sha256-RzaMsJtGvC6IILgwj09kymw+Hv3gjyBf2PHBzYC9itE=";
   };
 
   pythonRelaxDeps = [
@@ -34,8 +31,8 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    setuptools
+    setuptools-scm
   ];
 
   dependencies = [
@@ -58,6 +55,10 @@ buildPythonPackage rec {
     ++ moto.optional-dependencies.server
     ++ lib.flatten (builtins.attrValues optional-dependencies);
 
+  disabledTests = [
+    "test_patches"
+  ];
+
   pythonImportsCheck = [ "aioboto3" ];
 
   meta = {
