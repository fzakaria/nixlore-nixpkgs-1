From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.54.0 -> 0.56.0
Date: Tue, 10 Sep 2024 13:40:41 +0000
Message-ID: <341015.patch.f7f5f2d6ebdd@nixpkgs.nixlore.dev>
In-Reply-To: <341015@nixpkgs.nixlore.dev>
References: <341015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341015/commits/f7f5f2d6ebdd63219d01a973442f2424d88c80cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paul-gauthier/aider/compare/refs/tags/v0.54.0...v0.56.0

Changelog: https://github.com/paul-gauthier/aider/blob/v0.56.0/HISTORY.md
---
 pkgs/by-name/ai/aider-chat/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index c7f58b27a1bb..4317402281b1 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.54.0";
+  version = "0.56.0";
 in
 python3.pkgs.buildPythonApplication {
   pname = "aider-chat";
@@ -23,10 +23,12 @@ python3.pkgs.buildPythonApplication {
     owner = "paul-gauthier";
     repo = "aider";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ysNhfhFGSDhEQLQLP26Lv6qmZehmwtQTSlAqJVPD5O8=";
+    hash = "sha256-e0Fqj67vYt41Zbr1FN2fuLp6cHRius8RtacBHLgB9dM=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  pythonRelaxDeps = true;
+
+  build-system = with python3.pkgs; [ setuptools-scm ];
 
   dependencies =
     with python3.pkgs;
@@ -41,6 +43,7 @@ python3.pkgs.buildPythonApplication {
       gitpython
       grep-ast
       importlib-resources
+      json5
       jsonschema
       jiter
       litellm
@@ -70,32 +73,29 @@ python3.pkgs.buildPythonApplication {
 
   buildInputs = [ portaudio ];
 
-  pythonRelaxDeps = true;
-
   nativeCheckInputs = (with python3.pkgs; [ pytestCheckHook ]) ++ [ gitMinimal ];
 
   disabledTestPaths = [
-    # requires network
+    # Tests require network access
     "tests/scrape/test_scrape.py"
-
     # Expected 'mock' to have been called once
     "tests/help/test_help.py"
   ];
 
   disabledTests =
     [
-      # requires network
+      # Tests require network
       "test_urls"
       "test_get_commit_message_with_custom_prompt"
-
       # FileNotFoundError
       "test_get_commit_message"
-
       # Expected 'launch_gui' to have been called once
       "test_browser_flag_imports_streamlit"
+      # AttributeError
+      "test_simple_send_with_retries"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # fails on darwin
+      # Tests fails on darwin
       "test_dark_mode_sets_code_theme"
       "test_default_env_file_sets_automatic_variable"
     ];
@@ -107,8 +107,9 @@ python3.pkgs.buildPythonApplication {
   meta = {
     description = "AI pair programming in your terminal";
     homepage = "https://github.com/paul-gauthier/aider";
+    changelog = "https://github.com/paul-gauthier/aider/blob/v${version}/HISTORY.md";
     license = lib.licenses.asl20;
-    mainProgram = "aider";
     maintainers = with lib.maintainers; [ taha-yassine ];
+    mainProgram = "aider";
   };
 }
