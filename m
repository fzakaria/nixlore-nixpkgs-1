From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-ollama: 0.8.2 -> 0.9.1
Date: Thu, 06 Mar 2025 13:52:29 +0000
Message-ID: <387600.patch.2b77c05accc2@nixpkgs.nixlore.dev>
In-Reply-To: <387600@nixpkgs.nixlore.dev>
References: <387600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387600/commits/2b77c05accc2c754396e8f334272b7760ab2a38a
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/taketwo/llm-ollama/compare/0.8.2...0.9.1
Changelog: https://github.com/taketwo/llm-ollama/releases/tag/0.9.1

Also add pytest-asyncio so we don't have to disable tests.
---
 .../python-modules/llm-ollama/default.nix        | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index aebebd7543af..6c255aa76c55 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -15,18 +15,20 @@
 
   # tests
   pytestCheckHook,
+  pytest-asyncio,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "llm-ollama";
-  version = "0.8.2";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "taketwo";
     repo = "llm-ollama";
     tag = version;
-    hash = "sha256-/WAugfkI4izIQ7PoKM9epd/4vFxYPvsiwDbEqqTdMq4=";
+    hash = "sha256-NAJ0tfGRQOxYVAi2X0AI2d9+wyUS3ro1bfMSViZjaR0=";
   };
 
   build-system = [
@@ -43,14 +45,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-  ];
-
-  # These tests try to access the filesystem and fail
-  disabledTests = [
-    "test_registered_model"
-    "test_registered_chat_models"
-    "test_registered_embedding_models"
-    "test_registered_models_when_ollama_is_down"
+    pytest-asyncio
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [
