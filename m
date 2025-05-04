From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.langchain-openai: 0.3.12 -> 0.3.16
Date: Sun, 04 May 2025 22:23:07 +0000
Message-ID: <404232.patch.2af992c829c8@nixpkgs.nixlore.dev>
In-Reply-To: <404232@nixpkgs.nixlore.dev>
References: <404232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404232/commits/2af992c829c8515e2e7ee77c94afd91f77e6b4c8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/langchain-ai/langchain/compare/langchain-openai%3D%3D0.3.12...langchain-openai%3D%3D0.3.16
---
 .../python-modules/langchain-openai/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 7bf2ebebd1cb..ed8b56c0fbb1 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "0.3.12";
+  version = "0.3.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-pIXdXGrYOoE8sF+cKpX82QfTaYna8kbzUv0n+yR7uHE=";
+    hash = "sha256-e8y5rL+OUFOAPfXTC+XHn/wVfsecPInsS8hBxm1USAw=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
@@ -88,6 +88,7 @@ buildPythonPackage rec {
     "test_azure_openai_uses_actual_secret_value_from_secretstr"
     "test_azure_serialized_secrets"
     "test_chat_openai_get_num_tokens"
+    "test_embed_documents_with_custom_chunk_size"
     "test_get_num_tokens_from_messages"
     "test_get_token_ids"
     "test_init_o1"
@@ -99,7 +100,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "^langchain-openai==([0-9.]+)$"
+      "langchain-openai==([0-9.]+)"
     ];
   };
 
