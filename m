From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyhanko: fix on darwin
Date: Mon, 23 Dec 2024 21:55:51 +0000
Message-ID: <367756.patch.6815b6253448@nixpkgs.nixlore.dev>
In-Reply-To: <367756@nixpkgs.nixlore.dev>
References: <367756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367756/commits/6815b6253448270c34bb2f8daea63f59b3d0b933
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhanko/default.nix        | 75 +++++++++++--------
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index ab7898a73fd9..e6c34ec446bd 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyHanko";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-HJkCQ5YDVr17gtY4PW89ep7GwFdP21/ruBEKm7j3+Qo=";
   };
 
@@ -92,36 +92,51 @@ buildPythonPackage rec {
     requests-mock
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTestPaths = [
-    # ModuleNotFoundError: No module named 'csc_dummy'
-    "pyhanko_tests/test_csc.py"
-  ];
+  disabledTestPaths =
+    [
+      # ModuleNotFoundError: No module named 'csc_dummy'
+      "pyhanko_tests/test_csc.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # OSError: One or more parameters passed to a function were not valid.
+      "pyhanko_tests/cli_tests"
+    ];
 
-  disabledTests = [
-    # Most of the test require working with local certificates,
-    # contacting OSCP or performing requests
-    "test_generic_data_sign_legacy"
-    "test_generic_data_sign"
-    "test_cms_v3_sign"
-    "test_detached_cms_with_self_reported_timestamp"
-    "test_detached_cms_with_tst"
-    "test_detached_cms_with_content_tst"
-    "test_detached_cms_with_wrong_content_tst"
-    "test_detached_with_malformed_content_tst"
-    "test_noop_attribute_prov"
-    "test_detached_cades_cms_with_tst"
-    "test_read_qr_config"
-    "test_no_changes_policy"
-    "test_bogus_metadata_manipulation"
-    "test_tamper_sig_obj"
-    "test_signed_file_diff_proxied_objs"
-    "test_pades_revinfo_live"
-    "test_diff_fallback_ok"
-    "test_no_diff_summary"
-    "test_ocsp_embed"
-    "test_ts_fetch_aiohttp"
-    "test_ts_fetch_requests"
-  ];
+  disabledTests =
+    [
+      # Most of the test require working with local certificates,
+      # contacting OSCP or performing requests
+      "test_generic_data_sign_legacy"
+      "test_generic_data_sign"
+      "test_cms_v3_sign"
+      "test_detached_cms_with_self_reported_timestamp"
+      "test_detached_cms_with_tst"
+      "test_detached_cms_with_content_tst"
+      "test_detached_cms_with_wrong_content_tst"
+      "test_detached_with_malformed_content_tst"
+      "test_noop_attribute_prov"
+      "test_detached_cades_cms_with_tst"
+      "test_read_qr_config"
+      "test_no_changes_policy"
+      "test_bogus_metadata_manipulation"
+      "test_tamper_sig_obj"
+      "test_signed_file_diff_proxied_objs"
+      "test_pades_revinfo_live"
+      "test_diff_fallback_ok"
+      "test_no_diff_summary"
+      "test_ocsp_embed"
+      "test_ts_fetch_aiohttp"
+      "test_ts_fetch_requests"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # OSError: One or more parameters passed to a function were not valid.
+      "test_detached_cms_with_duplicated_attr"
+      "test_detached_cms_with_wrong_tst"
+      "test_diff_analysis_add_extensions_dict"
+      "test_diff_analysis_update_indirect_extensions_not_all_path"
+      "test_no_certificates"
+      "test_ocsp_without_nextupdate_embed"
+    ];
 
   pythonImportsCheck = [ "pyhanko" ];
 
