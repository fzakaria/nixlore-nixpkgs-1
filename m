From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.unstructured: enable tests
Date: Sat, 12 Dec 2026 17:56:43 +0000
Message-ID: <601445.patch.b289616d0158@nixpkgs.nixlore.dev>
In-Reply-To: <601445@nixpkgs.nixlore.dev>
References: <601445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601445/commits/b289616d015886c7bbc8425fa6f485bad6d64a72
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/unstructured/default.nix   | 95 ++++++++++++++++++-
 1 file changed, 92 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index 422e6d8580f5..fa80795669b2 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -57,6 +57,16 @@
   unstructured-inference,
   # unstructured-pytesseract,
   xlrd,
+
+  # tests
+  freezegun,
+  networkx,
+  pandoc,
+  pydantic,
+  pytest-benchmark,
+  pytest-mock,
+  pytest-xdist,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -178,9 +188,88 @@ buildPythonPackage (finalAttrs: {
     "unstructured.partition.auto"
   ];
 
-  # The test suite needs network access, example documents and many unpackaged
-  # dependencies (unstructured-pytesseract, langdetect-rs, pip-licenses, ...).
-  doCheck = false;
+  nativeCheckInputs = [
+    freezegun
+    networkx
+    pandoc
+    pydantic
+    pytest-benchmark
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+  ]
+  # chunking-tokens (tiktoken) is left out: it downloads its encodings from the network,
+  # and the token-based chunking tests skip without it
+  ++ lib.unique (
+    finalAttrs.passthru.optional-dependencies.csv
+    ++ finalAttrs.passthru.optional-dependencies.docx
+    ++ finalAttrs.passthru.optional-dependencies.epub
+    ++ finalAttrs.passthru.optional-dependencies.md
+    ++ finalAttrs.passthru.optional-dependencies.odt
+    ++ finalAttrs.passthru.optional-dependencies.pptx
+    ++ finalAttrs.passthru.optional-dependencies.xlsx
+  );
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    # upstream's Makefile exports this as "false", which the code reads as set
+    export UNSTRUCTURED_INCLUDE_DEBUG_METADATA=1
+  '';
+
+  enabledTestPaths = [ "test_unstructured" ];
+
+  disabledTestPaths = [
+    # need unstructured-pytesseract or pi-heif, which are not packaged, and a newer
+    # unstructured-inference
+    "test_unstructured/partition/pdf_image"
+    "test_unstructured/partition/test_auto.py"
+    "test_unstructured/partition/test_strategies.py"
+    "test_unstructured/partition/common/test_common.py"
+    "test_unstructured/partition/utils/test_sorting.py"
+    "test_unstructured/metrics/test_evaluate.py"
+    "test_unstructured/metrics/test_table_alignment.py"
+    "test_unstructured/metrics/test_table_detection_metrics.py"
+    "test_unstructured/metrics/test_table_structure.py"
+    "test_unstructured/metrics/test_text_extraction.py"
+    # need langdetect-rs, which is not packaged
+    "test_unstructured/partition/common/test_lang.py"
+    # need soffice from libreoffice
+    "test_unstructured/partition/test_doc.py"
+    "test_unstructured/partition/test_ppt.py"
+    # need torch, transformers, cv2 or weaviate-client, which are optional and heavy
+    "test_unstructured/cleaners/test_translate.py"
+    "test_unstructured/staging/test_huggingface.py"
+    "test_unstructured/metrics/test_detection_prediction_ownership.py"
+    "test_unstructured/metrics/test_detection_threshold_precision.py"
+    "test_unstructured/partition/utils/test_xycut.py"
+    "test_unstructured/staging/test_weaviate.py"
+  ];
+
+  disabledTests = [
+    # the runtime spaCy model download is disabled in postPatch
+    "test_auto_install_stays_the_default"
+    "test_the_install_lock_serializes_separate_process_groups"
+    "test_spacy_auto_install"
+    # start a bare interpreter without the test environment on its path
+    "test_blocked_daemon_transport_does_not_prevent_process_exit"
+    "it_import_unstructured_succeeds_when_opted_out"
+    "it_import_unstructured_runs_telemetry_once_by_default"
+    "it_import_unstructured_uses_a_bounded_gpu_probe"
+    "test_fresh_spawn_and_import_silence"
+    # the source tree is under $TMPDIR, so its files have no last-modified date
+    "test_partition_csv_from_file_path_gets_last_modified_from_filesystem"
+    "test_partition_docx_from_file_path_gets_last_modified_from_filesystem"
+    "test_partition_html_from_filename_pulls_last_modified_from_filesystem"
+    "test_partition_pptx_from_file_path_gets_last_modified_from_filesystem"
+    # partitions PDF and image attachments, which needs the OCR stack
+    "test_partition_msg_can_process_attachments"
+    # tiktoken downloads its encodings from the network
+    "it_fills_the_token_budget_when_combining_short_sections"
+    # expect json.dumps(indent=...) to hit RecursionError and skip only on Python 3.14+,
+    # but Python 3.13 here also uses the C encoder for indented output
+    "and_it_raises_ValueError_when_a_valid_payload_is_too_deep_to_pretty_print"
+    "and_it_raises_ValueError_when_a_valid_line_is_too_deep_to_pretty_print"
+  ];
 
   meta = {
     description = "Open source libraries and APIs to build custom preprocessing pipelines for labeling, training, or production machine learning pipelines";
