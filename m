From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python312Packages.langchain-aws: 0.2.1 -> 0.2.11
Date: Wed, 22 Jan 2025 12:28:18 +0000
Message-ID: <375812.patch.7cd51d70956c@nixpkgs.nixlore.dev>
In-Reply-To: <375812@nixpkgs.nixlore.dev>
References: <375812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375812/commits/7cd51d70956c16e348d6765cd8726a08a083e448
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain-aws/compare/refs/tags/v0.2.1...0.2.11

Changelog: https://github.com/langchain-ai/langchain-aws/releases/tag/v0.2.11
---
 pkgs/development/python-modules/langchain-aws/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 640cf8884099..f0e5eeecb711 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -10,6 +10,7 @@
   boto3,
   langchain-core,
   numpy,
+  pydantic,
 
   # tests
   langchain-standard-tests,
@@ -19,20 +20,22 @@
 
 buildPythonPackage rec {
   pname = "langchain-aws";
-  version = "0.2.1";
+  version = "0.2.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-aws";
     tag = "v${version}";
-    hash = "sha256-LHhyEkgu1sjOk4E4WMy4vYGyikqdVD3WvRPjoAP1CfA=";
+    hash = "sha256-tEkwa+rpitGxstci754JH5HCqD7+WX0No6ielJJnbxk=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "--snapshot-warn-unused" "" \
       --replace-fail "--cov=langchain_aws" ""
+    substituteInPlace tests/unit_tests/{test_standard.py,chat_models/test_bedrock_converse.py} \
+      --replace-fail "langchain_standard_tests" "langchain_tests"
   '';
 
   sourceRoot = "${src.name}/libs/aws";
@@ -43,6 +46,7 @@ buildPythonPackage rec {
     boto3
     langchain-core
     numpy
+    pydantic
   ];
 
   pythonRelaxDeps = [
