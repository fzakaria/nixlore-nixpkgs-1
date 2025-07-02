From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-cte: 1.3.3 -> 2.0.0
Date: Wed, 02 Jul 2025 17:53:08 +0000
Message-ID: <421865.patch.228be7ac8cb6@nixpkgs.nixlore.dev>
In-Reply-To: <421865@nixpkgs.nixlore.dev>
References: <421865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421865/commits/228be7ac8cb6b5f65059cc209e565ad9bdf9c724
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cte/default.nix     | 41 +++++--------------
 1 file changed, 10 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/django-cte/default.nix b/pkgs/development/python-modules/django-cte/default.nix
index c5c5dd5a2cfd..7617efdf83a3 100644
--- a/pkgs/development/python-modules/django-cte/default.nix
+++ b/pkgs/development/python-modules/django-cte/default.nix
@@ -3,53 +3,32 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  unittestCheckHook,
-  setuptools,
+  flit-core,
   django,
+  pytest-unmagic,
 }:
 
 buildPythonPackage rec {
   pname = "django-cte";
-  version = "1.3.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dimagi";
     repo = "django-cte";
     tag = "v${version}";
-    hash = "sha256-OCENg94xHBeeE4A2838Cu3q2am2im2X4SkFSjc6DuhE=";
+    hash = "sha256-DPbvmxTh24gTGvqzBg1VVN1LHxhGc+r81RITCuyccfw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    flit-core
+  ];
 
   dependencies = [ django ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    # Require Database connection
-    "test_cte_queryset"
-    "test_experimental_left_outer_join"
-    "test_explain"
-    "test_left_outer_join_on_empty_result_set_cte"
-    "test_named_ctes"
-    "test_named_simple_ctes"
-    "test_non_cte_subquery"
-    "test_outerref_in_cte_query"
-    "test_simple_cte_query"
-    "test_update_cte_query"
-    "test_update_with_subquery"
-    "test_heterogeneous_filter_in_cte"
-    "test_raw_cte_sql"
-    "test_alias_as_subquery"
-    "test_alias_change_in_annotation"
-    "test_attname_should_not_mask_col_name"
-    "test_pickle_recursive_cte_queryset"
-    "test_recursive_cte_query"
-    "test_recursive_cte_reference_in_condition"
-    "test_union_with_first"
-    "test_union_with_select_related_and_first"
-    "test_union_with_select_related_and_order"
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-unmagic
   ];
 
   pythonImportsCheck = [ "django_cte" ];
