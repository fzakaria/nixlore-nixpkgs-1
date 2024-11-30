From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.azure-kusto-data: refactor
Date: Sat, 30 Nov 2024 12:19:36 +0000
Message-ID: <360391.patch.747acc25bf0d@nixpkgs.nixlore.dev>
In-Reply-To: <360391@nixpkgs.nixlore.dev>
References: <360391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360391/commits/747acc25bf0d25234bc4c3bdefee02ed686b3518
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-kusto-data/default.nix              | 61 ++++++++++++-------
 1 file changed, 39 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/azure-kusto-data/default.nix b/pkgs/development/python-modules/azure-kusto-data/default.nix
index a4ead5a9be5a..869e972a0161 100644
--- a/pkgs/development/python-modules/azure-kusto-data/default.nix
+++ b/pkgs/development/python-modules/azure-kusto-data/default.nix
@@ -1,17 +1,20 @@
 {
   lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  python-dateutil,
-  requests,
+  aiohttp,
+  asgiref,
+  azure-core,
   azure-identity,
-  msal,
+  buildPythonPackage,
+  fetchFromGitHub,
   ijson,
-  azure-core,
-  asgiref,
-  aiohttp,
+  msal,
   pandas,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-dateutil,
+  pythonOlder,
+  requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -19,40 +22,54 @@ buildPythonPackage rec {
   version = "4.6.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-tfOnb6rFjTzg4af26gK5gk1185mejAiaDvetE/r4L0Q=";
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "azure-kusto-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rm8G3/WAUlK1/80uk3uiTqDA5hUIr+VVZEmPe0mYBjI=";
   };
 
+  sourceRoot = "${src.name}/${pname}";
+
   build-system = [ setuptools ];
 
   dependencies = [
-    python-dateutil
-    requests
+    azure-core
     azure-identity
-    msal
     ijson
-    azure-core
+    msal
+    python-dateutil
+    requests
   ];
 
   optional-dependencies = {
-    pandas = [ pandas ];
     aio = [
       aiohttp
       asgiref
     ];
+    pandas = [ pandas ];
   };
 
-  # Tests require secret connection strings
-  # and a network connection.
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "azure.kusto.data" ];
 
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/aio/test_async_token_providers.py"
+    "tests/test_token_providers.py"
+    "tests/test_e2e_data.py"
+  ];
+
   meta = {
-    changelog = "https://github.com/Azure/azure-kusto-python/releases/tag/v${version}";
     description = "Kusto Data Client";
-    homepage = "https://github.com/Azure/azure-kusto-python";
+    homepage = "https://pypi.org/project/azure-kusto-data/";
+    changelog = "https://github.com/Azure/azure-kusto-python/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pyrox0 ];
   };
