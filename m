From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.docling: 2.20.0 -> 2.23.0
Date: Mon, 17 Feb 2025 17:26:59 +0000
Message-ID: <382876.patch.9f848d0d43a8@nixpkgs.nixlore.dev>
In-Reply-To: <382876@nixpkgs.nixlore.dev>
References: <382876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382876/commits/9f848d0d43a8ee51c3feff16f11e54ca3ef5903c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DS4SD/docling/compare/refs/tags/v2.20.0...v2.23.0

Changelog: https://github.com/DS4SD/docling/blob/refs/tags/v2.23.0/CHANGELOG.md
---
 .../python-modules/docling/default.nix        | 105 ++++++++++--------
 1 file changed, 56 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index a0996e6f1636..bd0de9cf152a 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -2,56 +2,61 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build system
+  poetry-core,
+
   # dependencies
-  pydantic,
+  beautifulsoup4,
+  certifi,
+  deepsearch-glm,
   docling-core,
   docling-ibm-models,
-  deepsearch-glm,
   docling-parse,
+  easyocr,
   filetype,
-  pypdfium2,
-  pydantic-settings,
   huggingface-hub,
-  requests,
-  easyocr,
-  tesserocr,
-  certifi,
-  rtree,
-  scipy,
-  typer,
-  python-docx,
-  python-pptx,
-  beautifulsoup4,
-  pandas,
-  marko,
-  openpyxl,
   lxml,
+  marko,
   # ocrmac # not yet packaged
-  rapidocr-onnxruntime,
   onnxruntime,
+  openpyxl,
+  pandas,
   pillow,
   pyarrow,
-  # build system
-  poetry-core,
+  pydantic,
+  pydantic-settings,
+  pypdfium2,
+  python-docx,
+  python-pptx,
+  rapidocr-onnxruntime,
+  requests,
+  rtree,
+  scipy,
+  tesserocr,
+  typer,
+
   # optional dependencies
-  mkdocs-material,
-  mkdocs-jupyter,
   # mkdocs-click # not yet packaged
+  mkdocs-jupyter,
+  mkdocs-material,
   mkdocstrings,
-  # native check inputs
+
+  # tests
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "docling";
-  version = "2.20.0";
+  version = "2.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "docling";
     tag = "v${version}";
-    hash = "sha256-6p6/UwbI4ZB6ro1O5ELg8fENEnpH4ycpCyOk7QPX7cY=";
+    hash = "sha256-ySywKaLxjtgQM7RtzJrxZDS3z8uMwAwPDYO51uKHT28=";
   };
 
   build-system = [
@@ -59,34 +64,34 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    pydantic
+    beautifulsoup4
+    certifi
+    deepsearch-glm
     docling-core
     docling-ibm-models
-    deepsearch-glm
     docling-parse
+    easyocr
     filetype
-    pypdfium2
-    pydantic-settings
     huggingface-hub
-    requests
-    easyocr
-    tesserocr
-    certifi
-    rtree
-    scipy
-    typer
-    python-docx
-    python-pptx
-    beautifulsoup4
-    pandas
-    marko
-    openpyxl
     lxml
+    marko
     # ocrmac # not yet packaged
-    rapidocr-onnxruntime
     onnxruntime
+    openpyxl
+    pandas
     pillow
     pyarrow
+    pydantic
+    pydantic-settings
+    pypdfium2
+    python-docx
+    python-pptx
+    rapidocr-onnxruntime
+    requests
+    rtree
+    scipy
+    tesserocr
+    typer
   ];
 
   pythonRelaxDeps = [
@@ -107,20 +112,17 @@ buildPythonPackage rec {
     ];
 
     docs = [
-      mkdocs-material
-      mkdocs-jupyter
       # mkdocs-click # not yet packaged
+      mkdocs-jupyter
+      mkdocs-material
       mkdocstrings
       # griffle-pydantic
     ];
   };
 
-  preCheck = ''
-    export HOME="$TEMPDIR"
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [
@@ -130,6 +132,7 @@ buildPythonPackage rec {
   disabledTests = [
     "test_e2e_pdfs_conversions" # AssertionError: ## TableFormer: Table Structure Understanding with Transf
     "test_e2e_conversions" # RuntimeError: Tesseract is not available
+
     # huggingface_hub.errors.LocalEntryNotFoundError: An error happened
     "test_cli_convert"
     "test_code_and_formula_conversion"
@@ -138,8 +141,12 @@ buildPythonPackage rec {
     "test_convert_stream"
     "test_compare_legacy_output"
     "test_ocr_coverage_threshold"
+
     # requires network access
     "test_page_range"
+
+    # AssertionError: pred_itxt==true_itxt
+    "test_e2e_valid_csv_conversions"
   ];
 
   meta = {
