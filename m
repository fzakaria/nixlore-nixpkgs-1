From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.llama-index-core: 0.12.35 -> 0.12.36
Date: Thu, 01 May 2025 16:34:05 +0000
Message-ID: <403354.patch.dafea017b523@nixpkgs.nixlore.dev>
In-Reply-To: <403354@nixpkgs.nixlore.dev>
References: <403354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403354/commits/dafea017b52389c865332e36b39d5343ddb4874c
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-core/default.nix  | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index b5b77dc0b4d6..3fd53444b66c 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.12.35";
+  version = "0.12.36";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${version}";
-    hash = "sha256-qBLCuQjkUNER70wJiWH6pEN4D2J9L8emGQukdlWAAYU=";
+    hash = "sha256-Wfugrzn/7Ihv3WQTNx09OaxeMG9sDk/ZVHQcZlKynRw=";
   };
 
   sourceRoot = "${src.name}/${pname}";
@@ -133,13 +133,17 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests require network access
-    "test_from_namespaced_persist_dir"
-    "test_from_persist_dir"
     "test_context_extraction_basic"
-    "test_context_extraction_oversized_document"
     "test_context_extraction_custom_prompt"
-    "test_multiple_documents_context"
+    "test_context_extraction_oversized_document"
+    "test_document_block_from_b64"
+    "test_document_block_from_bytes"
+    "test_document_block_from_path"
+    "test_document_block_from_url"
+    "test_from_namespaced_persist_dir"
+    "test_from_persist_dir"
     "test_mimetype_raw_data"
+    "test_multiple_documents_context"
     # asyncio.exceptions.InvalidStateError: invalid state
     "test_workflow_context_to_dict_mid_run"
     "test_SimpleDirectoryReader"
