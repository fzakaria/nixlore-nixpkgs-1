From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.guidance: 0.2.0 -> 0.2.1
Date: Mon, 28 Apr 2025 17:39:53 +0000
Message-ID: <402586.patch.254c91261055@nixpkgs.nixlore.dev>
In-Reply-To: <402586@nixpkgs.nixlore.dev>
References: <402586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402586/commits/254c9126105522a872a7aea87b27582a0df6d179
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/guidance-ai/guidance/compare/refs/tags/0.2.0...refs/tags/0.2.1

Changelog: https://github.com/guidance-ai/guidance/releases/tag/v0.2.1
---
 .../python-modules/guidance/default.nix       | 23 ++-----------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/guidance/default.nix b/pkgs/development/python-modules/guidance/default.nix
index 9244661e87da..c08c56a68533 100644
--- a/pkgs/development/python-modules/guidance/default.nix
+++ b/pkgs/development/python-modules/guidance/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage rec {
   pname = "guidance";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "guidance-ai";
     repo = "guidance";
     tag = version;
-    hash = "sha256-dZfz/P4+dTHdGFhLAdwX0D/QRdojqNy8+UCbFk0QeTM=";
+    hash = "sha256-FBnND9kCIVmE/IEz3TNOww8x0EAH6TTBYfKTprqSbDg=";
   };
 
   build-system = [
@@ -91,11 +91,6 @@ buildPythonPackage rec {
 
   disabledTests = [
     # require network access
-    "test_commit_point"
-    "test_fstring"
-    "test_fstring_custom"
-    "test_gpt2"
-    "test_image_from_bytes"
     "test_ll_backtrack_stop"
     "test_ll_dolphin"
     "test_ll_fighter"
@@ -106,26 +101,12 @@ buildPythonPackage rec {
     "test_ll_pop_tokens"
     "test_ll_stop_quote_comma"
     "test_llparser"
-    "test_local_image"
-    "test_openai_chat_without_roles"
-    "test_openai_class_detection"
-    "test_recursion_error"
-    "test_remote_image"
-    "test_remote_image_not_found"
-    "test_select_simple"
     "test_str_method_smoke"
-    "test_token_count"
-    "test_token_healing"
 
     # flaky tests
     "test_remote_mock_gen" # frequently fails when building packages in parallel
   ];
 
-  disabledTestPaths = [
-    # require network access
-    "tests/unit/test_tokenizers.py"
-  ];
-
   preCheck = ''
     rm tests/conftest.py
   '';
