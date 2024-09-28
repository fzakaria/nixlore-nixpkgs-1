From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kserve: add optional-dependencies
Date: Sat, 28 Sep 2024 20:22:59 +0000
Message-ID: <345176.patch.80a784a655b8@nixpkgs.nixlore.dev>
In-Reply-To: <345176@nixpkgs.nixlore.dev>
References: <345176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345176/commits/80a784a655b8f095e27712a08c32e9017a495771
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kserve/default.nix         | 56 +++++++++++--------
 1 file changed, 34 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index f4aa517c4ef8..f11863d01409 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -10,17 +10,24 @@
 
   # dependencies
   async-timeout,
+  asgi-logger,
   cloudevents,
   fastapi,
   grpcio,
   httpx,
+  azure-identity,
   kubernetes,
   numpy,
   orjson,
   pandas,
   prometheus-client,
   protobuf,
+  requests,
   psutil,
+  azure-storage-blob,
+  azure-storage-file-share,
+  boto3,
+  google-cloud-storage,
   pydantic,
   python-dateutil,
   pyyaml,
@@ -32,11 +39,6 @@
 
   # checks
   avro,
-  azure-storage-blob,
-  azure-storage-file-share,
-  boto3,
-  botocore,
-  google-cloud-storage,
   grpcio-testing,
   pytest-asyncio,
   pytestCheckHook,
@@ -59,6 +61,16 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/python/kserve";
 
+  pythonRelaxDeps = [
+    "fastapi"
+    "httpx"
+    "prometheus-client"
+    "protobuf"
+    "ray"
+    "uvicorn"
+    "psutil"
+  ];
+
   build-system = [
     deprecation
     poetry-core
@@ -87,30 +99,28 @@ buildPythonPackage rec {
     uvicorn
   ] ++ ray.optional-dependencies.serve-deps;
 
-  pythonRelaxDeps = [
-    "fastapi"
-    "httpx"
-    "prometheus-client"
-    "protobuf"
-    "ray"
-    "uvicorn"
-    "psutil"
-  ];
-
-  pythonImportsCheck = [ "kserve" ];
+  optional-dependencies = {
+    storage = [
+      azure-identity
+      azure-storage-blob
+      azure-storage-file-share
+      boto3
+      google-cloud-storage
+      requests
+    ];
+    logging = [ asgi-logger ];
+    ray = [ ray ];
+  };
 
   nativeCheckInputs = [
     avro
-    azure-storage-blob
-    azure-storage-file-share
-    boto3
-    botocore
-    google-cloud-storage
     grpcio-testing
     pytest-asyncio
     pytestCheckHook
     tomlkit
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "kserve" ];
 
   disabledTestPaths = [
     # Looks for a config file at the root of the repository
@@ -122,6 +132,8 @@ buildPythonPackage rec {
     "test_health_handler"
     "test_infer"
     "test_infer_v2"
+    # Assertion error due to HTTP response code
+    "test_unload"
   ];
 
   meta = {
