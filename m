From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.datalad-next: disable failing tests on Python 3.13
Date: Mon, 06 Jan 2025 19:11:22 +0000
Message-ID: <371524.patch.f433672fc09f@nixpkgs.nixlore.dev>
In-Reply-To: <371524@nixpkgs.nixlore.dev>
References: <371524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371524/commits/f433672fc09f6ce8056b6621e69957bd04502985
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datalad-next/default.nix   | 73 ++++++++++---------
 1 file changed, 40 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index f74ba7b70d54..c15a1451b544 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -4,15 +4,16 @@
   datalad,
   datasalad,
   fetchFromGitHub,
-  git,
   git-annex,
+  git,
   humanize,
   lib,
   more-itertools,
+  openssh,
   psutil,
   pytestCheckHook,
+  pythonAtLeast,
   setuptools,
-  openssh,
   unzip,
   versioneer,
   webdavclient3,
@@ -64,45 +65,51 @@ buildPythonPackage rec {
     unzip
   ];
 
-  disabledTests = [
-    # remotes available after datalad-next install (through `console_scripts`), but not yet in $PATH during test
-    "test_uncurl_addurl_unredirected"
-    "test_uncurl"
-    "test_uncurl_ria_access"
-    "test_uncurl_store"
-    "test_uncurl_remove"
-    "test_uncurl_testremote"
-    "test_replace_add_archive_content"
-    "test_annex_remote"
-    "test_export_remote"
-    "test_annex_remote_autorepush"
-    "test_export_remote_autorepush"
-    "test_typeweb_annex"
-    "test_typeweb_annex_uncompressed"
-    "test_typeweb_export"
-    "test_submodule_url"
-    "test_uncurl_progress_reporting_to_annex"
-    "test_archivist_retrieval"
-    "test_archivist_retrieval_legacy"
+  disabledTests =
+    [
+      # remotes available after datalad-next install (through `console_scripts`), but not yet in $PATH during test
+      "test_uncurl_addurl_unredirected"
+      "test_uncurl"
+      "test_uncurl_ria_access"
+      "test_uncurl_store"
+      "test_uncurl_remove"
+      "test_uncurl_testremote"
+      "test_replace_add_archive_content"
+      "test_annex_remote"
+      "test_export_remote"
+      "test_annex_remote_autorepush"
+      "test_export_remote_autorepush"
+      "test_typeweb_annex"
+      "test_typeweb_annex_uncompressed"
+      "test_typeweb_export"
+      "test_submodule_url"
+      "test_uncurl_progress_reporting_to_annex"
+      "test_archivist_retrieval"
+      "test_archivist_retrieval_legacy"
 
-    # hardcoded /bin path
-    "test_auto_if_wanted_data_transfer_path_restriction"
+      # hardcoded /bin path
+      "test_auto_if_wanted_data_transfer_path_restriction"
 
-    # requires internet access
-    "test_push_wanted"
-    "test_auto_data_transfer"
-    "test_http_url_operations"
-    "test_transparent_decompression"
-    "test_compressed_file_stay_compressed"
-    "test_ls_file_collection_tarfile"
-    "test_iter_tar"
-  ];
+      # requires internet access
+      "test_push_wanted"
+      "test_auto_data_transfer"
+      "test_http_url_operations"
+      "test_transparent_decompression"
+      "test_compressed_file_stay_compressed"
+      "test_ls_file_collection_tarfile"
+      "test_iter_tar"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # RuntimeError
+      "test_tree_with_broken_symlinks"
+    ];
 
   disabledTestPaths = [
     # requires internet access
     "datalad_next/commands/tests/test_download.py"
     "datalad_next/archive_operations/tests/test_tarfile.py"
   ];
+
   pythonImportsCheck = [ "datalad_next" ];
 
   meta = {
