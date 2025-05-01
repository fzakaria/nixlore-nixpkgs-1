From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ypy-websocket: disable failing test due to unmaintained dependency
Date: Thu, 01 May 2025 21:38:06 +0000
Message-ID: <403461.patch.7d14fdcaf941@nixpkgs.nixlore.dev>
In-Reply-To: <403461@nixpkgs.nixlore.dev>
References: <403461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403461/commits/7d14fdcaf941a142632256e0738a738c4fd07500
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ypy-websocket/default.nix  | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ypy-websocket/default.nix b/pkgs/development/python-modules/ypy-websocket/default.nix
index c75ca5256a5c..13cf2bbe3d17 100644
--- a/pkgs/development/python-modules/ypy-websocket/default.nix
+++ b/pkgs/development/python-modules/ypy-websocket/default.nix
@@ -1,12 +1,17 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
+
+  # dependencies
   aiosqlite,
   anyio,
   y-py,
+
+  # testing
   pytest-asyncio,
   pytestCheckHook,
   uvicorn,
@@ -16,9 +21,7 @@
 buildPythonPackage rec {
   pname = "ypy-websocket";
   version = "0.12.4";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "y-crdt";
@@ -27,13 +30,11 @@ buildPythonPackage rec {
     hash = "sha256-48x+MUhev9dErC003XOP3oGKd5uOghlBFgcR8Nm/0xs=";
   };
 
-  pythonRelaxDeps = [ "aiofiles" ];
+  build-system = [ hatchling ];
 
-  nativeBuildInputs = [
-    hatchling
-  ];
+  pythonRelaxDeps = [ "aiofiles" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiosqlite
     anyio
     y-py
@@ -41,6 +42,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ypy_websocket" ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
@@ -51,6 +54,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # requires installing yjs Node.js module
     "tests/test_ypy_yjs.py"
+    # Depends on no longer maintained ypy
+    "tests/test_asgi.py"
   ];
 
   meta = {
