From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.jupysql: disable broken tests due to duckdb>=1.1.0
Date: Fri, 01 Nov 2024 12:46:16 +0000
Message-ID: <352864.patch.e7998d1f1f6b@nixpkgs.nixlore.dev>
In-Reply-To: <352864@nixpkgs.nixlore.dev>
References: <352864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352864/commits/e7998d1f1f6bb91386e6fa95cac0d13304b48e6e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupysql/default.nix            | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index 350c2e43c8f2..01fa1c0f3163 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -84,6 +84,21 @@ buildPythonPackage rec {
   disabledTests = [
     # AttributeError: 'DataFrame' object has no attribute 'frame_equal'
     "test_resultset_polars_dataframe"
+    # all of these are broken with later versions of duckdb; see
+    # https://github.com/ploomber/jupysql/issues/1030
+    "test_resultset_getitem"
+    "test_resultset_dict"
+    "test_resultset_len"
+    "test_resultset_dicts"
+    "test_resultset_dataframe"
+    "test_resultset_csv"
+    "test_resultset_str"
+    "test_resultset_repr_html_when_feedback_is_2"
+    "test_resultset_repr_html_with_reduced_feedback"
+    "test_invalid_operation_error"
+    "test_resultset_config_autolimit_dict"
+    # fails due to strict warnings
+    "test_calling_legacy_plotting_functions_displays_warning"
   ];
 
   disabledTestPaths = [
