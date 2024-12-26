From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.deal: disable failing test
Date: Thu, 26 Dec 2024 20:29:08 +0000
Message-ID: <368407.patch.7473e3acec0c@nixpkgs.nixlore.dev>
In-Reply-To: <368407@nixpkgs.nixlore.dev>
References: <368407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368407/commits/7473e3acec0cae5bdb828ff90f7408c77f96716e
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deal/default.nix           | 51 +++++++++++--------
 1 file changed, 29 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index ee77c8ff77c7..f37377526fdf 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -12,6 +12,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
+  pythonAtLeast,
   sphinx,
   typeguard,
   urllib3,
@@ -52,28 +53,34 @@ buildPythonPackage rec {
     vaa
   ];
 
-  disabledTests = [
-    # Tests need internet access
-    "test_smoke_has"
-    "test_pure_offline"
-    "test_raises_doesnt_override_another_contract"
-    "test_raises_doesnt_override_another_contract_async"
-    "test_raises_generator"
-    # AttributeError: module 'vaa' has no attribute 'Error'
-    "test_source_vaa_scheme"
-    "test_vaa_scheme_and_custom_exception"
-    "test_scheme_string_validation_args_correct"
-    "test_method_chain_decorator_with_scheme_is_fulfilled"
-    "test_scheme_contract_is_satisfied_when_setting_arg"
-    "test_scheme_contract_is_satisfied_within_chain"
-    "test_scheme_errors_rewrite_message"
-    # assert errors
-    "test_doctest"
-    "test_no_violations"
-    "test_source_get_lambda_multiline_splitted_dec"
-    # assert basically correct but fails in string match due to '' removed
-    "test_unknown_command"
-  ];
+  disabledTests =
+    [
+      # Tests need internet access
+      "test_smoke_has"
+      "test_pure_offline"
+      "test_raises_doesnt_override_another_contract"
+      "test_raises_doesnt_override_another_contract_async"
+      "test_raises_generator"
+      # AttributeError: module 'vaa' has no attribute 'Error'
+      "test_source_vaa_scheme"
+      "test_vaa_scheme_and_custom_exception"
+      "test_scheme_string_validation_args_correct"
+      "test_method_chain_decorator_with_scheme_is_fulfilled"
+      "test_scheme_contract_is_satisfied_when_setting_arg"
+      "test_scheme_contract_is_satisfied_within_chain"
+      "test_scheme_errors_rewrite_message"
+      # assert errors
+      "test_doctest"
+      "test_no_violations"
+      "test_source_get_lambda_multiline_splitted_dec"
+      # assert basically correct but fails in string match due to '' removed
+      "test_unknown_command"
+    ]
+    ++ lib.optional (pythonAtLeast "3.13") [
+      # assert basically correct but string match fails in due to
+      # ('pathlib._local', 'Path.write_text') != ('pathlib', 'Path.write_text')
+      "test_infer"
+    ];
 
   disabledTestPaths = [
     # Test needs internet access
