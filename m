From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.azure-kusto-ingest: refactor
Date: Sat, 30 Nov 2024 12:19:37 +0000
Message-ID: <360391.patch.b7396ef667e6@nixpkgs.nixlore.dev>
In-Reply-To: <360391@nixpkgs.nixlore.dev>
References: <360391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360391/commits/b7396ef667e66f0612f8391e15ff7f4a3c95dd2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-kusto-ingest/default.nix            | 35 +++++++++++++------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/azure-kusto-ingest/default.nix b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
index d5572fbbf56e..9dff851fd88e 100644
--- a/pkgs/development/python-modules/azure-kusto-ingest/default.nix
+++ b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
@@ -1,13 +1,18 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
+  aiohttp,
   azure-kusto-data,
   azure-storage-blob,
   azure-storage-queue,
-  tenacity,
+  buildPythonPackage,
+  fetchFromGitHub,
   pandas,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  responses,
+  setuptools,
+  tenacity,
 }:
 
 buildPythonPackage rec {
@@ -15,6 +20,8 @@ buildPythonPackage rec {
   version = "4.6.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.10";
+
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-kusto-python";
@@ -22,7 +29,7 @@ buildPythonPackage rec {
     hash = "sha256-rm8G3/WAUlK1/80uk3uiTqDA5hUIr+VVZEmPe0mYBjI=";
   };
 
-  sourceRoot = "${src.name}/azure-kusto-ingest";
+  sourceRoot = "${src.name}/${pname}";
 
   build-system = [ setuptools ];
 
@@ -37,16 +44,24 @@ buildPythonPackage rec {
     pandas = [ pandas ];
   };
 
-  # Tests require secret connection strings
-  # and a network connection.
-  doCheck = false;
+  nativeCheckInputs = [
+    aiohttp
+    pytest-asyncio
+    pytestCheckHook
+    responses
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "azure.kusto.ingest" ];
 
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_e2e_ingest.py"
+  ];
+
   meta = {
+    description = "Module for Kusto Ingest";
+    homepage = "https://github.com/Azure/azure-kusto-python/tree/master/azure-kusto-ingest";
     changelog = "https://github.com/Azure/azure-kusto-python/releases/tag/v${version}";
-    description = "Kusto Ingest Client";
-    homepage = "https://github.com/Azure/azure-kusto-python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pyrox0 ];
   };
