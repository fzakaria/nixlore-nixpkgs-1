From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-agents: 0.26.1 -> 0.27.0
Date: Sat, 12 Dec 2026 12:22:51 +0000
Message-ID: <601310.patch.1d24e1c1c7d6@nixpkgs.nixlore.dev>
In-Reply-To: <601310@nixpkgs.nixlore.dev>
References: <601310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601310/commits/1d24e1c1c7d686d85439e3187b46f41e9bd6489f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openai/openai-agents-python/releases/tag/v0.27.0
---
 .../python-modules/openai-agents/default.nix  | 201 +++++++++++-------
 1 file changed, 124 insertions(+), 77 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 99ad9989bda4..7c0bc202254c 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -1,63 +1,86 @@
 {
   lib,
+  stdenv,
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
+  fakeredis,
+  fastapi,
+  gitMinimal,
+  inline-snapshot,
+  pytest-asyncio,
+  pytest-mock,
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
@@ -137,76 +160,100 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  pythonImportsCheck = [ "agents" ];
+
   nativeCheckInputs = [
+    addBinToPathHook
     aiosqlite
+    fakeredis
     fastapi
+    gitMinimal
     inline-snapshot
     pytest-asyncio
+    pytest-mock
     pytestCheckHook
     twilio
   ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  pythonImportsCheck = [ "agents" ];
+  # Some tests run the helper scripts from .github/scripts/
+  postPatch = ''
+    patchShebangs .github/scripts
+  '';
+
+  preCheck = ''
+    export CI=0
+  '';
+
+  disabledTestMarks = lib.optionals stdenv.hostPlatform.isDarwin [
+    # sandbox-exec cannot be nested inside the nix sandbox
+    "requires_native_macos_sandbox"
+  ];
 
   disabledTestPaths = [
-    # Require files from .github/scripts/ not shipped in the sdist
-    "tests/test_change_detection.py"
-    "tests/test_check_optional_truthiness.py"
-    "tests/test_release_automation.py"
-    "tests/test_release_provenance.py"
-    "tests/test_run_serial_tests.py"
-    "tests/test_update_rclone_pin.py"
-    # Require integration_tests module which is not in the sdist
-    "tests/test_released_api_contract.py"
-    "tests/test_run_state_compatibility_corpus.py"
-    # Missing dependencies
-    "tests/extensions/sandbox/test_vercel_provider_contract.py"
-    "tests/extensions/memory/test_sqlalchemy_session.py"
-    "tests/extensions/memory/test_redis_session.py"
+    # Tests the docs translation script, requires mkdocs & co.
     "tests/docs/test_translate_docs.py"
+
+    # Missing dependency: vercel-sandbox
+    "tests/extensions/sandbox/test_vercel_provider_contract.py"
+
+    # MCPError: Connection closed (stdio test server fails to start)
     "tests/mcp/test_mcp_pagination_integration.py"
-    "tests/test_run_examples_script.py"
-    # Other issues (depends on .github/scripts/, )
-    "examples/"
-    "tests/sandbox/test_runtime.py"
+
+    # Tests generate stub scripts using `#!/usr/bin/env` which is absent from the sandbox
     "tests/test_asyncio_stability_command.py"
-    "tests/test_code_change_verification_runner.py"
-    "tests/test_code_change_verification_policy.py"
-    "tests/sandbox/integration_tests/test_runner_pause_resume.py"
+
+    # Tests look for traceback frames in src/agents, but we test the installed package
     "tests/test_error_logging_redaction.py"
-    "tests/test_integration_runner.py"
-    "tests/test_output_tool.py"
-    "tests/test_release_please.py"
-    "tests/test_repository_workflow_interfaces.py"
-    "tests/test_responses_tracing.py"
-    "tests/test_usage.py"
   ];
 
   disabledTests = [
-    # cache_write_tokens_details field absent
+    # Same as above: traceback frames are looked up in src/agents
+    "test_async_realtime_handoff_detaches_session_from_redacted_error_traceback"
+    "test_synchronous_realtime_handoff_clears_redacted_error_traceback"
+    "test_synchronous_realtime_handoff_preserves_diagnostic_traceback_locals"
+
+    # cache_write_tokens_details field absent (requires a more recent openai)
     "test_any_llm_chat_stream_populates_span_before_yielding_completed"
-    "test_any_llm_chat_stream_preserves_trace_data_at_completed[ModelTracing"
-    "test_external_clear_resets_stale_branch_before_default_reads[usage"
+    "test_any_llm_chat_stream_preserves_trace_data_at_completed"
+    "test_external_clear_resets_stale_branch_before_default_reads"
+    "test_get_response_creates_trace"
     "test_get_response_span_exports_usage"
+    "test_non_data_tracing_preserves_response_id_without_response"
     "test_preserves_usage_data"
+    "test_stream_non_data_tracing_preserves_response_id_without_response"
+    "test_stream_response_creates_trace"
+    "test_stream_response_failed_or_incomplete_terminal_event_creates_trace"
     "test_stream_span_is_populated_before_yielding_completed"
     "test_stream_span_is_recorded_for_a_consumer_that_stops_at_the_terminal_event"
-    # Realtime session tests fail in the sandbox
-    "test_async_realtime_handoff_detaches_session_from_redacted_error_traceback"
-    "test_synchronous_realtime_handoff_clears_redacted_error_traceback"
-    "test_synchronous_realtime_handoff_preserves_diagnostic_traceback_locals"
+    "test_usage_serialization_preserves_cache_write_tokens"
+    "test_usage_snapshot_delta_and_span_preserve_cache_write_tokens"
+
+    # ModuleNotFoundError: No module named 'temporalio.openai_agents'
+    "test_local_temporal_entrypoint_refuses_auto_mode"
+
+    # AssertionError: assert 'noop' == 'local'
+    "test_runner_merges_sandbox_instructions_and_tools"
+    "test_runner_persists_workspace_and_tool_choice_state_across_sandbox_resume"
+    "test_runner_preserves_unix_local_lifecycle_state_across_pause_and_resume"
+    "test_runner_restores_all_sandbox_agents_from_run_state_across_handoffs"
+    "test_runner_restores_duplicate_name_sandbox_sessions_after_json_roundtrip"
+    "test_runner_restores_legacy_current_sandbox_payload_after_json_roundtrip"
+    "test_runner_serializes_unique_sandbox_resume_keys_for_duplicate_agent_names"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 1] Operation not permitted: '/usr/bin'
+    # (the nix sandbox forbids stat-ing host paths and python<3.14's Path.is_dir() does not catch it)
+    "test_unix_local_confined_exec_command_allows_common_darwin_interpreter_roots"
+    "test_unix_local_confined_exec_command_omits_host_paths_removed_from_child_path"
   ];
 
-  preCheck = ''
-    export PATH="$PATH:$out/bin"
-    export CI=0
-  '';
+  __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Lightweight, powerful framework for multi-agent workflows";
     homepage = "https://github.com/openai/openai-agents-python";
-    changelog = "https://github.com/openai/openai-agents-python/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/openai/openai-agents-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.bryanhonof ];
   };
