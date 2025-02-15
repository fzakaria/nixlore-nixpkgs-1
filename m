From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python312Packages.s3fs: enable fixed tests
Date: Sat, 15 Feb 2025 02:21:09 +0000
Message-ID: <382202.patch.90bfc1de2292@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202/commits/90bfc1de229298c58b8b108912456051136a810a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s3fs/default.nix           | 92 ++-----------------
 1 file changed, 8 insertions(+), 84 deletions(-)

diff --git a/pkgs/development/python-modules/s3fs/default.nix b/pkgs/development/python-modules/s3fs/default.nix
index af5ae376c84f..71832865e313 100644
--- a/pkgs/development/python-modules/s3fs/default.nix
+++ b/pkgs/development/python-modules/s3fs/default.nix
@@ -3,9 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # buildInputs
-  docutils,
-
   # build-system
   setuptools,
 
@@ -33,20 +30,21 @@ buildPythonPackage rec {
     hash = "sha256-nnfvccORDspj54sRxL3d0hn4MpzKYGKE2Kl0v/wLaNw=";
   };
 
-  buildInputs = [ docutils ];
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = [
-    "fsspec"
+  build-system = [
+    setuptools
   ];
 
   dependencies = [
     aiobotocore
-    aiohttp
     fsspec
+    aiohttp
   ];
 
+  optional-dependencies = {
+    awscli = aiobotocore.optional-dependencies.awscli;
+    boto3 = aiobotocore.optional-dependencies.boto3;
+  };
+
   pythonImportsCheck = [ "s3fs" ];
 
   nativeCheckInputs = [
@@ -59,80 +57,6 @@ buildPythonPackage rec {
   disabledTests = [
     # require network access
     "test_async_close"
-
-    # AssertionError: assert ['x', 'y'] == []
-    "test_with_data"
-
-    # AssertionError: assert ['1', 'x', 'y'] == []
-    "test_clear_empty"
-    "test_no_dircache"
-
-    # KeyError: 'ChecksumAlgorithm'
-    "test_info"
-
-    # KeyError:
-    # del d[1]
-    "test_complex_keys"
-
-    # TypeError: string indices must be integers, not 'str'
-    "test_bucket_versioning"
-    "test_bulk_delete"
-    "test_copy_with_source_and_destination_as_list"
-    "test_cp_directory_recursive"
-    "test_dynamic_add_rm"
-    "test_get_directory_to_existing_directory"
-    "test_get_directory_to_new_directory"
-    "test_get_directory_without_files_with_same_name_prefix"
-    "test_get_file_info_with_selector"
-    "test_get_file_to_existing_directory"
-    "test_get_file_to_file_in_existing_directory"
-    "test_get_file_to_file_in_new_directory"
-    "test_get_file_to_new_directory"
-    "test_get_glob_edge_cases"
-    "test_get_glob_to_existing_directory"
-    "test_get_glob_to_new_directory"
-    "test_get_list_of_files_to_existing_directory"
-    "test_get_list_of_files_to_new_directory"
-    "test_get_with_source_and_destination_as_list"
-    "test_move[False]"
-    "test_move[True]"
-    "test_new_bucket"
-    "test_new_bucket_auto"
-    "test_pipe_exclusive"
-    "test_put_directory_recursive"
-    "test_put_directory_to_existing_directory"
-    "test_put_directory_to_new_directory"
-    "test_put_directory_without_files_with_same_name_prefix"
-    "test_put_file_to_existing_directory"
-    "test_put_file_to_file_in_existing_directory"
-    "test_put_file_to_file_in_new_directory"
-    "test_put_file_to_new_directory"
-    "test_put_glob_edge_cases"
-    "test_put_glob_to_existing_directory"
-    "test_put_glob_to_new_directory"
-    "test_put_list_of_files_to_existing_directory"
-    "test_put_list_of_files_to_new_directory"
-    "test_rm"
-    "test_rm_invalidates_cache"
-    "test_rm_recursive_folder"
-    "test_s3_big_ls"
-    "test_s3fs_etag_preserving_multipart_copy"
-    "test_tags"
-
-    # ExceptionGroup: errors while tearing down <Function test_copy_two_files_new_directory> (2 sub-exceptions)
-    "test_copy_directory_to_existing_directory"
-    "test_copy_directory_to_new_directory"
-    "test_copy_directory_without_files_with_same_name_prefix"
-    "test_copy_file_to_existing_directory"
-    "test_copy_file_to_file_in_existing_directory"
-    "test_copy_file_to_file_in_new_directory"
-    "test_copy_file_to_new_directory"
-    "test_copy_glob_edge_cases"
-    "test_copy_glob_to_existing_directory"
-    "test_copy_glob_to_new_directory"
-    "test_copy_list_of_files_to_existing_directory"
-    "test_copy_list_of_files_to_new_directory"
-    "test_copy_two_files_new_directory"
   ];
 
   __darwinAllowLocalNetworking = true;
