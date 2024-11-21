From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.uproot: 5.5.0 -> 5.5.1
Date: Thu, 21 Nov 2024 16:57:53 +0000
Message-ID: <357938.patch.2aed365b52a9@nixpkgs.nixlore.dev>
In-Reply-To: <357938@nixpkgs.nixlore.dev>
References: <357938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357938/commits/2aed365b52a91562ba2866a63003be1497a48c2d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/uproot5/compare/refs/tags/v5.5.0...v5.5.1

Changelog: https://github.com/scikit-hep/uproot5/releases/tag/v5.5.1
---
 .../python-modules/uproot/default.nix         | 73 ++++++++++---------
 1 file changed, 39 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index 2fea117b29aa..196879d2e17e 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -26,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "uproot";
-  version = "5.5.0";
+  version = "5.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "uproot5";
     rev = "refs/tags/v${version}";
-    hash = "sha256-letdC246I9LDqEnLCOTz51cBnQGbkrsR/i7UN6EMcDA=";
+    hash = "sha256-a5gCsv8iBUUASHCJIpxFbgBXTSm/KJOTt6fvSvP/Lio=";
   };
 
   build-system = [
@@ -63,45 +64,49 @@ buildPythonPackage rec {
     export HOME="$(mktemp -d)"
   '';
 
-  disabledTests = [
-    # Tests that try to download files
-    "test_descend_into_path_classname_of"
-    "test_fallback"
-    "test_file"
-    "test_fsspec_cache_http"
-    "test_fsspec_cache_http_directory"
-    "test_fsspec_chunks"
-    "test_fsspec_globbing_http"
-    "test_fsspec_writing_http"
-    "test_fsspec_writing_memory"
-    "test_fsspec_writing_ssh"
-    "test_http"
-    "test_http_fallback"
-    "test_http_multipart"
-    "test_http_port"
-    "test_http_size"
-    "test_http_size_port"
-    "test_issue_1054_filename_colons"
-    "test_multiple_page_lists"
-    "test_no_multipart"
-    "test_open_fsspec_github"
-    "test_open_fsspec_http"
-    "test_open_fsspec_ss"
-    "test_pickle_roundtrip_http"
-    "test_split_ranges_if_large_file_in_http"
-    # Cyclic dependency with dask-awkward
-    "test_dask_duplicated_keys"
-    "test_decompression_executor_for_dask"
-    "test_decompression_threadpool_executor_for_dask"
-  ];
+  disabledTests =
+    [
+      # Tests that try to download files
+      "test_descend_into_path_classname_of"
+      "test_fallback"
+      "test_fsspec_cache_http"
+      "test_fsspec_cache_http_directory"
+      "test_fsspec_chunks"
+      "test_fsspec_globbing_http"
+      "test_http"
+      "test_http_fallback_workers"
+      "test_http_multipart"
+      "test_http_port"
+      "test_http_size"
+      "test_http_size_port"
+      "test_http_workers"
+      "test_issue176"
+      "test_issue176_again"
+      "test_issue_1054_filename_colons"
+      "test_no_multipart"
+      "test_open_fsspec_github"
+      "test_open_fsspec_http"
+      "test_pickle_roundtrip_http"
+
+      # Cyclic dependency with dask-awkward
+      "test_dask_duplicated_keys"
+      "test_decompression_executor_for_dask"
+      "test_decompression_threadpool_executor_for_dask"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Tries to connect to localhost:22
+      # PermissionError: [Errno 1] Operation not permitted
+      "test_open_fsspec_ssh"
+    ];
 
   disabledTestPaths = [
     # Tests that try to download files
     "tests/test_0066_fix_http_fallback_freeze.py"
-    "tests/test_0088_read_with_http.py"
     "tests/test_0220_contiguous_byte_ranges_in_http.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "uproot" ];
 
   meta = {
