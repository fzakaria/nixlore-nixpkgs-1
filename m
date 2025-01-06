From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.guidance: fix tests
Date: Mon, 06 Jan 2025 13:52:47 +0000
Message-ID: <371448.patch.5db9794b9f5e@nixpkgs.nixlore.dev>
In-Reply-To: <371448@nixpkgs.nixlore.dev>
References: <371448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371448/commits/5db9794b9f5e9960dbb1d9b353abd2c1478892b1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/guidance/default.nix       | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/guidance/default.nix b/pkgs/development/python-modules/guidance/default.nix
index 676e2f3a5299..5ace5b0b4240 100644
--- a/pkgs/development/python-modules/guidance/default.nix
+++ b/pkgs/development/python-modules/guidance/default.nix
@@ -8,18 +8,25 @@
   setuptools,
   wheel,
   aiohttp,
+  azure-core,
+  azure-identity,
+  bitsandbytes,
   diskcache,
   fastapi,
   gptcache,
+  jsonschema,
   msal,
   numpy,
   openai,
   ordered-set,
+  pandas,
+  papermill,
   platformdirs,
   protobuf,
   pyformlang,
   requests,
   tiktoken,
+  transformers,
   torch,
   uvicorn,
 }:
@@ -64,7 +71,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    azure-core
+    azure-identity
+    bitsandbytes
+    jsonschema
+    pandas
+    papermill
     torch
+    transformers
   ];
 
   disabledTests = [
@@ -82,13 +96,26 @@ buildPythonPackage rec {
 
     # flaky tests
     "test_remote_mock_gen" # frequently fails when building packages in parallel
+
+    # requires "langchain_benchmarks"
+    "test_retrieve_langchain_err"
   ];
 
   disabledTestPaths = [
     # require network access
-    "tests/library/test_gen.py"
+    "tests/model_integration/"
+    "tests/model_specific/"
+    "tests/need_credentials/"
+    "tests/notebooks/test_notebooks.py"
+    "tests/server/test_server.py"
+    "tests/unit/library/test_image.py"
+    "tests/unit/test_tokenizers.py"
   ];
 
+  preInstallCheck = ''
+    export HF_HOME=$(mktemp -d)
+  '';
+
   preCheck = ''
     export HOME=$TMPDIR
   '';
