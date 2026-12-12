From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-agents: 0.26.1 -> 0.27.0
Date: Sat, 12 Dec 2026 12:22:51 +0000
Message-ID: <601310.patch.35179dca074f@nixpkgs.nixlore.dev>
In-Reply-To: <601310@nixpkgs.nixlore.dev>
References: <601310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601310/commits/35179dca074fda784f1b781680a7177134a95569
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openai/openai-agents-python/releases/tag/v0.27.0
---
 .../python-modules/openai-agents/default.nix  | 111 +++++++++++-------
 1 file changed, 67 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 99ad9989bda4..41adf703f484 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -1,63 +1,82 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  griffelib,
+  mcp,
+  openai,
+  pydantic,
+  requests,
+  typing-extensions,
+  websockets,
+
+  # optional-dependencies
+  # voice:
+  numpy,
+  # viz:
+  graphviz,
+  # litellm:
+  litellm,
   aiohttp,
-  aiosqlite,
+  filelock,
+  # sqlalchemy:
+  sqlalchemy,
   asyncpg,
-  boto3,
-  buildPythonPackage,
-  cbor2,
+  # encrypt:
   cryptography,
+  # redis:
+  redis,
+  # mongodb:
+  pymongo,
+  # docker:
   docker,
-  e2b-code-interpreter,
+  # e2b:
   e2b,
-  fastapi,
-  fetchPypi,
-  filelock,
-  graphviz,
-  griffelib,
-  grpcio,
+  e2b-code-interpreter,
   h2,
-  hatchling,
-  inline-snapshot,
-  litellm,
-  mcp,
-  modal,
-  numpy,
-  openai,
   protobuf,
-  pydantic,
   pygments,
-  pymongo,
-  pytest-asyncio,
-  pytestCheckHook,
-  redis,
-  requests,
-  sqlalchemy,
+  # modal:
+  modal,
+  cbor2,
+  # s3:
+  boto3,
+  # temporal
   temporalio,
   textual,
-  typing-extensions,
+
+  # tests
+  addBinToPathHook,
+  aiosqlite,
+  fastapi,
+  inline-snapshot,
+  pytest-asyncio,
+  pytestCheckHook,
   twilio,
-  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "openai-agents";
-  version = "0.26.1";
+  version = "0.27.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "openai_agents";
-    hash = "sha256-Krt/nq0A88oD2tFskTZbplMlKnLvrJjNC639rNLJSjU=";
+  src = fetchFromGitHub {
+    owner = "openai";
+    repo = "openai-agents-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2bc0Uv87feodaYWSZ/EAxy3s4suBYZ+eoKtLp9wlvis=";
   };
 
+  build-system = [ hatchling ];
+
   pythonRelaxDeps = [
-    "openai"
     "urllib3"
   ];
-
-  build-system = [ hatchling ];
-
   dependencies = [
     griffelib
     mcp
@@ -137,7 +156,10 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  pythonImportsCheck = [ "agents" ];
+
   nativeCheckInputs = [
+    addBinToPathHook
     aiosqlite
     fastapi
     inline-snapshot
@@ -145,9 +167,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     twilio
   ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  pythonImportsCheck = [ "agents" ];
+  preCheck = ''
+    export CI=0
+  '';
 
   disabledTestPaths = [
     # Require files from .github/scripts/ not shipped in the sdist
@@ -157,9 +181,11 @@ buildPythonPackage (finalAttrs: {
     "tests/test_release_provenance.py"
     "tests/test_run_serial_tests.py"
     "tests/test_update_rclone_pin.py"
+
     # Require integration_tests module which is not in the sdist
     "tests/test_released_api_contract.py"
     "tests/test_run_state_compatibility_corpus.py"
+
     # Missing dependencies
     "tests/extensions/sandbox/test_vercel_provider_contract.py"
     "tests/extensions/memory/test_sqlalchemy_session.py"
@@ -167,6 +193,7 @@ buildPythonPackage (finalAttrs: {
     "tests/docs/test_translate_docs.py"
     "tests/mcp/test_mcp_pagination_integration.py"
     "tests/test_run_examples_script.py"
+
     # Other issues (depends on .github/scripts/, )
     "examples/"
     "tests/sandbox/test_runtime.py"
@@ -192,21 +219,17 @@ buildPythonPackage (finalAttrs: {
     "test_preserves_usage_data"
     "test_stream_span_is_populated_before_yielding_completed"
     "test_stream_span_is_recorded_for_a_consumer_that_stops_at_the_terminal_event"
+
     # Realtime session tests fail in the sandbox
     "test_async_realtime_handoff_detaches_session_from_redacted_error_traceback"
     "test_synchronous_realtime_handoff_clears_redacted_error_traceback"
     "test_synchronous_realtime_handoff_preserves_diagnostic_traceback_locals"
   ];
 
-  preCheck = ''
-    export PATH="$PATH:$out/bin"
-    export CI=0
-  '';
-
   meta = {
     description = "Lightweight, powerful framework for multi-agent workflows";
     homepage = "https://github.com/openai/openai-agents-python";
-    changelog = "https://github.com/openai/openai-agents-python/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/openai/openai-agents-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.bryanhonof ];
   };
