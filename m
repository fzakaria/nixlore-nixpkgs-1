From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.45.0 -> 0.46.0
Date: Fri, 11 Dec 2026 11:06:22 +0000
Message-ID: <600731.patch.8080a4855ea8@nixpkgs.nixlore.dev>
In-Reply-To: <600731@nixpkgs.nixlore.dev>
References: <600731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600731/commits/8080a4855ea8208fe19810fc6edeabdddbd28ed8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.45.0...0.46.0

Changelog: https://github.com/rerun-io/rerun/blob/0.46.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                   |  8 +++++---
 .../python-modules/rerun-notebook/default.nix       |  2 +-
 .../python-modules/rerun-sdk/default.nix            | 13 ++++++++++++-
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 9925f720e9cb..b20eb7ef4c29 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -16,6 +16,7 @@
   wasm-bindgen-cli_0_2_130,
 
   # buildInputs
+  aws-lc,
   freetype,
   glib,
   gtk3,
@@ -42,7 +43,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.45.0";
+  version = "0.46.0";
 
   __structuredAttrs = true;
 
@@ -55,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-3bOyKw0vo4G6yEnfhIYxI+G6Gyhz1EpcjstuBzpEoiw=";
+    hash = "sha256-mwiQymMTAyxiJ9+62UzWh4Tjlg69DWnSvEX+vPKtSA4=";
   };
 
   postPatch =
@@ -75,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-xEgsFnhyCKn3h29Enu9bjShXS3e0+WOmOfhJNYfFY/E=";
+  cargoHash = "sha256-loD6oTxTwK7yWpnU1siMDImckSM13Yq/iLTujfGdAFM=";
 
   cargoBuildFlags = [
     "--package"
@@ -154,6 +155,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     };
 
   buildInputs = [
+    aws-lc
     freetype
     glib
     gtk3
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 148d3786615b..3abd4ee71ffb 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-xVXk322VMEPthmSr1me2q2HxJc2esfXgclt9jz6KDFU=";
+    hash = "sha256-KypVfJmtGw6HtRBi83+ujZQslKngE1N29iTsShb3Qh4=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index b2ed98420f41..594d2e4b6083 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -28,6 +28,7 @@
   syrupy,
   tomli,
   torch,
+  torchcodec,
   torchvision,
 }:
 
@@ -87,6 +88,7 @@ buildPythonPackage {
   ];
 
   buildInputs = [
+    pkgs.aws-lc
     # zstd-sys is told to use the system zstd by the cargo setup hook (`ZSTD_SYS_USE_PKG_CONFIG`)
     pkgs.zstd
   ];
@@ -116,6 +118,7 @@ buildPythonPackage {
     syrupy
     tomli
     torch
+    torchcodec
     torchvision
   ];
 
@@ -144,8 +147,12 @@ buildPythonPackage {
     # ConnectionError: Connection: connecting to server: transport error
     "test_batch_shape"
     "test_catalog_client_accepts_http_url"
+    "test_chunk_iterator_failure_does_not_register"
+    "test_dataloader_samples_curated_spans"
     "test_default_storage_directory"
     "test_isolated_streams"
+    "test_kept_and_excluded_spans_narrow_a_curation"
+    "test_optimized_chunks_embed_segment_id"
     "test_roundtrip_parity"
     "test_send_dataframe_roundtrip"
     "test_server_ephemeral_port"
@@ -154,7 +161,10 @@ buildPythonPackage {
     "test_server_with_dataset_files"
     "test_server_with_dataset_prefix"
     "test_server_with_multiple_datasets"
+    "test_span_inputs_match_the_curation_timeline_and_type"
     "test_span_table_to_curation_loads_images_and_skips_missing_values"
+    "test_write_chunk_store_kind"
+    "test_write_chunks_requires_id_and_rejects_empty_stream"
 
     # AttributeError: 'datetime.datetime' object has no attribute 'value'
     "test_lenses_time_extraction"
@@ -207,7 +217,8 @@ buildPythonPackage {
     # not on `sys.path` as `scripts/ci` has no `__init__.py`.
     "scripts/ci/check_test_targets_test.py"
     "scripts/ci/mdlint_test.py"
-    "scripts/ci/test_numpy1.py"
+    "scripts/ci/test_lerobot.py"
+    "scripts/ci/test_wheel_extra.py"
 
     # "fixture 'benchmark' not found"
     "tests/python/log_benchmark/test_log_benchmark.py"
