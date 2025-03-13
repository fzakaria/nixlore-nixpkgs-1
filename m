From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python313Packages.ibm-cloud-sdk-core: enable previously failing tests
Date: Thu, 13 Mar 2025 18:13:10 +0000
Message-ID: <389579.patch.aee4e5681e8f@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/aee4e5681e8fe94c513c47000baf71bbc5095cb0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibm-cloud-sdk-core/default.nix            | 41 ++++++++-----------
 1 file changed, 16 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
index a89c1d4c5271..93ca544d6ae6 100644
--- a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
+++ b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
@@ -41,33 +41,24 @@ buildPythonPackage rec {
     responses
   ];
 
-  disabledTests =
-    [
-      # Various tests try to access credential files which are not included with the source distribution
-      "test_configure_service"
-      "test_cp4d_authenticator"
-      "test_cwd"
-      "test_files_dict"
-      "test_files_duplicate_parts"
-      "test_files_list"
-      "test_get_authenticator"
-      "test_gzip_compression_external"
-      "test_iam"
-      "test_read_external_sources_2"
-      "test_retry_config_external"
-      # assertion error due to requests brotli support
-      "test_http_client"
-      # Tests require network access
-      "test_tls_v1_2"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.12") [
-      # Tests are blocking or failing
-      "test_abstract_class_instantiation"
-      "test_abstract_class_instantiation"
-    ];
+  disabledTests = [
+    # Various tests try to access credential files which are not included with the source distribution
+    "test_configure_service"
+    "test_cp4d_authenticator"
+    "test_cwd"
+    "test_files_dict"
+    "test_files_duplicate_parts"
+    "test_files_list"
+    "test_get_authenticator"
+    "test_gzip_compression_external"
+    "test_iam"
+    "test_read_external_sources_2"
+    "test_retry_config_external"
+    # Tests require network access
+    "test_tls_v1_2"
+  ];
 
   disabledTestPaths = [
-    "test/test_container_token_manager.py"
     # Tests require credentials
     "test_integration/"
   ];
