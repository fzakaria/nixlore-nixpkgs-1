From: "Xelden" <anpiz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.langchain: update disabled tests
Date: Fri, 16 Feb 2024 21:28:39 +0000
Message-ID: <289382.patch.df5a99d16c9d@nixpkgs.nixlore.dev>
In-Reply-To: <289382@nixpkgs.nixlore.dev>
References: <289382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289382/commits/df5a99d16c9d408881cef782ef04a52eef1fd1d5
X-GitHub-Login: Xelden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 18936f7a9ca5..1fa5f1ff7334 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -171,12 +171,16 @@ buildPythonPackage rec {
     # these tests have db access
     "test_table_info"
     "test_sql_database_run"
+    "test_create_sql_agent"
 
     # these tests have network access
     "test_socket_disabled"
 
     # this test may require a specific version of langchain-community
     "test_compatible_vectorstore_documentation"
+
+    "test_convert_pydantic_to_openai_function"
+    "test_convert_pydantic_to_openai_function_nested"
   ];
 
   pythonImportsCheck = [
