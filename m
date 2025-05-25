From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.chromadb: 0.5.20 -> 0.6.3
Date: Sun, 25 May 2025 18:14:24 +0000
Message-ID: <410882.patch.bfe3c2de6ff8@nixpkgs.nixlore.dev>
In-Reply-To: <410882@nixpkgs.nixlore.dev>
References: <410882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410882/commits/bfe3c2de6ff8c44a5381ad28c2d0ca71c85b4078
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chromadb/default.nix       | 54 ++++++++++++++-----
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index e2f9faf49b38..726f11c846d6 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgs, # zstd hidden by python3Packages.zstd
   bcrypt,
   build,
   buildPythonPackage,
@@ -9,6 +10,7 @@
   fastapi,
   fetchFromGitHub,
   grpcio,
+  grpcio-tools,
   httpx,
   hypothesis,
   importlib-resources,
@@ -28,7 +30,6 @@
   posthog,
   protobuf,
   psutil,
-  pulsar-client,
   pydantic,
   pypika,
   pytest-asyncio,
@@ -36,22 +37,43 @@
   pythonOlder,
   pyyaml,
   requests,
+  rich,
   rustc,
   rustPlatform,
   setuptools-scm,
   setuptools,
+  starlette,
   tenacity,
   tokenizers,
   tqdm,
   typer,
   typing-extensions,
   uvicorn,
-  zstd,
 }:
 
+let
+  # https://github.com/chroma-core/chroma/pull/3872
+  starlette_0_45_3 = starlette.overridePythonAttrs (rec {
+    version = "0.45.3";
+    src = fetchFromGitHub {
+      owner = "encode";
+      repo = "starlette";
+      tag = version;
+      hash = "sha256-XONB+KDqokjqHqtwxIdsbMMx5eBjgjmMObLz/lRvaCM=";
+    };
+  });
+  fastapi_starlette_0_45_3 = fastapi.override ({
+    starlette = starlette_0_45_3;
+  });
+  opentelemetry-instrumentation-fastapi_starlette_0_45_3 =
+    opentelemetry-instrumentation-fastapi.override
+      ({
+        fastapi = fastapi_starlette_0_45_3;
+      });
+in
 buildPythonPackage rec {
   pname = "chromadb";
-  version = "0.5.20";
+  version = "0.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -60,20 +82,20 @@ buildPythonPackage rec {
     owner = "chroma-core";
     repo = "chroma";
     tag = version;
-    hash = "sha256-DQHkgCHtrn9xi7Kp7TZ5NP1EtFtTH5QOvne9PUvxsWc=";
+    hash = "sha256-yvAX8buETsdPvMQmRK5+WFz4fVaGIdNlfhSadtHwU5U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ZtCTg8qNCiqlH7RsZxaWUNAoazdgmXP2GtpjDpRdvbk=";
+    hash = "sha256-lHRBXJa/OFNf4x7afEJw9XcuDveTBIy3XpQ3+19JXn4=";
   };
 
   pythonRelaxDeps = [
-    "chroma-hnswlib"
-    "orjson"
+    "fastapi"
   ];
 
   build-system = [
+    grpcio-tools
     setuptools
     setuptools-scm
   ];
@@ -88,14 +110,14 @@ buildPythonPackage rec {
 
   buildInputs = [
     openssl
-    zstd
+    pkgs.zstd
   ];
 
   dependencies = [
     bcrypt
     build
     chroma-hnswlib
-    fastapi
+    fastapi_starlette_0_45_3
     grpcio
     httpx
     importlib-resources
@@ -105,16 +127,16 @@ buildPythonPackage rec {
     onnxruntime
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-grpc
-    opentelemetry-instrumentation-fastapi
+    opentelemetry-instrumentation-fastapi_starlette_0_45_3
     opentelemetry-sdk
     orjson
     overrides
     posthog
-    pulsar-client
     pydantic
     pypika
     pyyaml
     requests
+    rich
     tenacity
     tokenizers
     tqdm
@@ -130,6 +152,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  preBuild = ''
+    make -C idl proto_python
+  '';
+
   pythonImportsCheck = [ "chromadb" ];
 
   env = {
@@ -144,13 +170,14 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
+    # Deprecated nested given
+    # https://github.com/HypothesisWorks/hypothesis/pull/4283
+    "test_caches"
     # Tests are laky / timing sensitive
     "test_fastapi_server_token_authn_allows_when_it_should_allow"
     "test_fastapi_server_token_authn_rejects_when_it_should_reject"
     # Issue with event loop
     "test_http_client_bw_compatibility"
-    # Issue with httpx
-    "test_not_existing_collection_delete"
   ];
 
   disabledTestPaths = [
@@ -159,7 +186,6 @@ buildPythonPackage rec {
     "chromadb/test/db/test_system.py"
     "chromadb/test/ef/test_default_ef.py"
     "chromadb/test/property/"
-    "chromadb/test/property/test_cross_version_persist.py"
     "chromadb/test/stress/"
     "chromadb/test/test_api.py"
   ];
