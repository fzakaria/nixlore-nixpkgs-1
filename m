From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aiohttp-client-cache: refactor
Date: Sat, 14 Sep 2024 20:28:04 +0000
Message-ID: <341913.patch.56cc7996d7b8@nixpkgs.nixlore.dev>
In-Reply-To: <341913@nixpkgs.nixlore.dev>
References: <341913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341913/commits/56cc7996d7b88ed4f97e3779aa006036595080d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable tests
- add pythonImportsCheck
---
 .../aiohttp-client-cache/default.nix          | 71 ++++++++++++++++---
 1 file changed, 63 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
index 1bfd4b79953b..6f3116938465 100644
--- a/pkgs/development/python-modules/aiohttp-client-cache/default.nix
+++ b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
@@ -1,32 +1,87 @@
 {
   lib,
-  fetchPypi,
-  buildPythonPackage,
-  poetry-core,
+  aioboto3,
+  aiobotocore,
+  aiofiles,
   aiohttp,
+  aiosqlite,
   attrs,
+  buildPythonPackage,
+  faker,
+  fetchPypi,
   itsdangerous,
+  motor,
+  poetry-core,
+  pytest-aiohttp,
+  pytestCheckHook,
+  pythonOlder,
+  redis,
   url-normalize,
 }:
 
 buildPythonPackage rec {
-  pname = "aiohttp_client_cache";
+  pname = "aiohttp-client-cache";
   version = "0.11.1";
   pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
-    inherit pname version;
+    pname = "aiohttp_client_cache";
+    inherit version;
     hash = "sha256-MuY60hAkD4Ik8+Encv5TrBAs8kx88Y3bhqy7n9+eS28=";
   };
-  nativeBuildInputs = [ poetry-core ];
-  propagatedBuildInputs = [
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
     aiohttp
     attrs
     itsdangerous
     url-normalize
   ];
+
+  optional-dependencies = {
+    all = [
+      aioboto3
+      aiobotocore
+      aiofiles
+      aiosqlite
+      motor
+      redis
+    ];
+    dynamodb = [
+      aioboto3
+      aiobotocore
+    ];
+    filesystem = [
+      aiofiles
+      aiosqlite
+    ];
+    mongodb = [ motor ];
+    redis = [ redis ];
+    sqlite = [ aiosqlite ];
+  };
+
+  nativeCheckInputs = [
+    faker
+    pytest-aiohttp
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "aiohttp_client_cache" ];
+
+  disabledTestPaths = [
+    # Tests require running instances of the services
+    "test/integration/test_dynamodb.py"
+    "test/integration/test_redis.py"
+    "test/integration/test_sqlite.py"
+  ];
+
   meta = with lib; {
     description = "Async persistent cache for aiohttp requests";
-    homepage = "https://pypi.org/project/aiohttp-client-cache/";
+    homepage = "https://github.com/requests-cache/aiohttp-client-cache";
+    changelog = "https://github.com/requests-cache/aiohttp-client-cache/blob/v${version}/HISTORY.md";
     license = licenses.mit;
     maintainers = with maintainers; [ seirl ];
   };
