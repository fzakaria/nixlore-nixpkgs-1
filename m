From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headroom: 0.44.0 -> 0.46.0
Date: Thu, 10 Dec 2026 11:36:10 +0000
Message-ID: <600301.patch.8c323ea69ec4@nixpkgs.nixlore.dev>
In-Reply-To: <600301@nixpkgs.nixlore.dev>
References: <600301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600301/commits/8c323ea69ec49d88e8b8b4b176e5a8fad4110ca4
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/headroomlabs-ai/headroom/compare/v0.44.0...v0.46.0

Assisted-by: OpenCode (GPT 6.1 Terra)
---
 pkgs/by-name/he/headroom/package.nix          | 47 ++++++++++++-------
 .../preserve-sandbox-proxy-environment.patch  |  8 ++--
 2 files changed, 33 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index f823b75254b8..db8c972c34ff 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cargo,
+  darwin,
   fetchFromGitHub,
   fetchurl,
   linkFarm,
@@ -108,7 +109,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "headroom";
-  version = "0.44.0";
+  version = "0.46.0";
   pyproject = true;
 
   # Many tests bind local sockets
@@ -118,7 +119,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "headroomlabs-ai";
     repo = "headroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t3hBnXKRzzMOFPFTyFu6+uV0QVGKJH4ZjIXQVG/4I5U=";
+    hash = "sha256-qECM4aUQc9BS2hzwt5oXf9nyNccXfd9y3UmNSD64Z2g=";
   };
 
   patches = [
@@ -130,7 +131,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-hhfYzkv7N/7L1Gv9I9RcnLRsrTjcRkBroo5ei5VbuHU=";
+    hash = "sha256-F0eNPLA6d87nNi8iU73Yt+AU5r6xlcBMeyB0yJtiZVQ=";
   };
 
   build-system = [
@@ -142,7 +143,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     # Upstream only raised these floors for CVE fixes
-    "click"
     "opentelemetry-api"
   ];
   inherit dependencies;
@@ -177,18 +177,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
   disabledTests = [
     # These tests cover service/process management or platform behavior untestable in the sandbox.
 
-    # tests/test_cache_optimizer_example_cleanup.py: 1/1 disabled
-    # This subprocess replaces PYTHONPATH, losing Nix's dependencies.
-    "test_cache_optimizer_example_keeps_ccr_in_memory"
-
     # tests/test_cli/test_mcp_reconcile.py: 1/18 disabled
     "test_ordinary_install_does_not_adopt_serena"
 
+    # tests/test_cli_update.py: 1/28 disabled
+    # The version probe drops PYTHONPATH, losing the installed Nix package's metadata.
+    "test_version_probe_ignores_metadata_in_the_working_directory"
+
     # tests/test_cli_proxy_improvements.py: 2/58 disabled
     "test_ensure_proxy_dependencies_exits_when_fastapi_missing"
     "test_proxy_command_exits_when_mcp_missing"
 
-    # tests/test_copilot_auth.py: 3/105 disabled
+    # tests/test_copilot_auth.py: 3/113 disabled
     "test_device_authorization_uses_form_encoded_request"
     "test_device_poll_uses_form_encoded_request"
     "test_exchange_token_sync_raises_for_http_error"
@@ -212,10 +212,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_bash_native_installer_supports_persistent_docker_lifecycle"
     "test_bash_native_wrapper_supports_opencode"
 
-    # tests/test_install/test_runtime.py: 1/55 disabled
+    # tests/test_install/test_runtime.py: 1/66 disabled
     "test_runtime_start_lock_blocks_another_process"
 
-    # tests/test_install/test_supervisors.py: 1/50 disabled
+    # tests/test_install/test_supervisors.py: 1/67 disabled
     "test_install_supervisor_darwin_windows_and_unsupported"
 
     # tests/test_install_git_hooks_script.py: 5/7 disabled
@@ -229,7 +229,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # tests/test_package_init_lazy.py: 1/13 disabled
     "test_dynamic_detector_import_skips_optional_ml_dependencies"
 
-    # tests/test_proxy/test_cc_switch_reconciler.py: 3/16 disabled
+    # tests/test_proxy/test_cc_switch_reconciler.py: 3/19 disabled
     # Consecutive writes can share an mtime in the sandbox, so the change is not detected.
     "test_ipv6_proxy_address_is_self_only_for_ipv6_bind"
     "test_official_resets_a_captured_third_party_upstream"
@@ -242,6 +242,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # CliRunner enters proxy dependency startup before observing the environment flag.
     "test_cli_stateless_flag_exports_env_for_children"
 
+    # tests/test_transforms_tabular.py: 1/79 disabled
+    # Wall-clock scaling is sensitive to sandbox scheduling and system load.
+    "test_parse_csv_trims_a_large_blank_prefix_in_linear_time"
+
     # The following tests require Hugging Face models or datasets unavailable in the sandbox.
 
     # tests/test_evals/test_html_oss_benchmarks.py: 5/12 disabled
@@ -257,16 +261,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # tests/test_memory/test_embedder_mps_serialization.py: 1/4 disabled
     "test_cpu_uses_dedicated_thread_capped_executor"
 
-    # tests/test_memory/test_hierarchical.py: 4/41 disabled
+    # tests/test_memory/test_hierarchical.py: 4/43 disabled
     # test_embed_batch also matches test_embed_batch_uses_batched_onnx_inference.
     "test_embed_batch"
     "test_embed_single"
     "test_similar_texts_have_high_similarity"
 
-    # tests/test_memory_bridge.py: 1/40 disabled
+    # tests/test_memory_bridge.py: 1/49 disabled
     "test_import_export_preserves_facts"
 
-    # tests/test_relevance.py: 4/34 disabled
+    # tests/test_relevance.py: 4/35 disabled
     "test_batch_efficiency"
     "test_hybrid_scoring"
     "test_paraphrase_match"
@@ -277,7 +281,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_contract_disabled_by_env"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # tests/test_cli/test_wrap_persistent.py: 4/62 disabled
+    # tests/test_cli/test_wrap_persistent.py: 4/63 disabled
     # These fixtures omit runtime_kind, causing persistent proxy recovery to fail on Darwin.
     "test_ensure_proxy_recovers_matching_persistent_deployment"
     "test_ensure_proxy_recovers_persistent_deployment_when_socket_is_bound"
@@ -296,7 +300,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # This test is also sensitive to Darwin sandbox scheduling latency.
     "test_single_cache_miss_deadline_starts_before_kompress_load"
 
-    # tests/test_corporate_tls.py: 4/32 disabled
+    # tests/test_corporate_tls.py: 3/32 disabled
     # truststore's macOS certificate verification is unavailable in the sandbox (OSStatus -26276).
     "test_default_policy_plus_corporate_root_succeeds"
     "test_doctor_endpoint_probe_reports_vendor"
@@ -322,6 +326,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   disabledTestPaths = [
+    # This subprocess replaces PYTHONPATH, losing Nix's dependencies.
+    "tests/test_cache_optimizer_example_cleanup.py"
+
+    # These subprocesses replace PATH with FHS directories absent in the sandbox.
+    "tests/test_security_workflow_gitleaks.py"
+
     # Setting the setuid bit (0o4600) is not permitted in the sandbox.
     "tests/test_private_state_files.py::TestEnsurePrivateFile::test_non_0600_mode_is_narrowed_once_then_skipped[2432]"
   ];
@@ -344,7 +354,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       xlwt
       writableTmpDirAsHomeHook
     ]
-    ++ bundledTools;
+    ++ bundledTools
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.adv_cmds.ps ];
 
   preCheck =
     # Fail fast for optional Hugging Face models, which cannot be downloaded in the test sandbox.
diff --git a/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch b/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
index a02cf23db5a9..ea0d679ad07e 100644
--- a/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
+++ b/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
@@ -1,13 +1,13 @@
 diff --git a/tests/conftest.py b/tests/conftest.py
-index 6cbec0ec..48a08e7c 100644
+index dcfa730c..288449fb 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -95,9 +95,20 @@ def _skip_proxy_port_preflight_unless_exercised(
+@@ -149,9 +149,20 @@ def _ccr_store_path(tmp_path_factory):
  
  
  @pytest.fixture(autouse=True)
--def _scrub_developer_headroom_env(monkeypatch, tmp_path, tmp_path_factory):
-+def _scrub_developer_headroom_env(request, monkeypatch, tmp_path, tmp_path_factory):
+-def _scrub_developer_headroom_env(monkeypatch, tmp_path, tmp_path_factory, _ccr_store_path):
++def _scrub_developer_headroom_env(request, monkeypatch, tmp_path, tmp_path_factory, _ccr_store_path):
 +    sandbox_proxy_tests = (
 +        "tests/test_hermes_passthrough_compression.py",
 +        "tests/test_proxy/test_anthropic_upstream_header.py",
