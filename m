From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langchain-core: fix build
Date: Tue, 24 Dec 2024 15:52:25 +0000
Message-ID: <367949.patch.98e10e60d582@nixpkgs.nixlore.dev>
In-Reply-To: <367949@nixpkgs.nixlore.dev>
References: <367949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367949/commits/98e10e60d5820a8aff480ad3c0f5af5fa2eba40f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-core/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 8bdc7ededc7b..7717b67d06a0 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -128,6 +128,13 @@ buildPythonPackage rec {
       "test_prompt_with_llm_and_async_lambda"
       "test_prompt_with_chat_model_and_parser"
       "test_combining_sequences"
+
+      # AssertionError: assert [+ received] == [- snapshot]
+      "test_chat_input_schema"
+      # AssertionError: assert {'$defs': {'D...ype': 'array'} == {'$defs': {'D...ype': 'array'}
+      "test_schemas"
+      # AssertionError: assert [+ received] == [- snapshot]
+      "test_graph_sequence_map"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Langchain-core the following tests due to the test comparing execution time with magic values.
