From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.yamlfix: refactor
Date: Mon, 29 Apr 2024 16:12:23 +0000
Message-ID: <307791.patch.7bfdb06cfb03@nixpkgs.nixlore.dev>
In-Reply-To: <307791@nixpkgs.nixlore.dev>
References: <307791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307791/commits/7bfdb06cfb03fbcac4d13ea6fbc71985966b983a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamlfix/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
index 26b39ed87ed5..6119faec1dd8 100644
--- a/pkgs/development/python-modules/yamlfix/default.nix
+++ b/pkgs/development/python-modules/yamlfix/default.nix
@@ -26,12 +26,12 @@ buildPythonPackage rec {
     hash = "sha256-nadyBIzXHbWm0QvympRaYU38tuPJ3TPJg8EbvVv+4L0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     pdm-backend
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     maison
     ruyaml
@@ -59,16 +59,16 @@ buildPythonPackage rec {
     "test_corrects_one_file"
     "test_corrects_three_files"
     "test_empty_list_inline_comment_indentation"
+    "test_enforcing_flow_style_together_with_adjustable_newlines"
     "test_find_files"
     "test_fix_code_converts_non_valid_false_booleans"
     "test_ignores_correct_files"
     "test_include_exclude_files"
     "test_read_prefixed_environment_variables"
     "test_section_whitelines"
-    "test_whitelines"
     "test_sequence_style_env_enum_parsing"
     "test_verbose_option"
-    "test_enforcing_flow_style_together_with_adjustable_newlines"
+    "test_whitelines"
   ];
 
   meta = with lib; {
