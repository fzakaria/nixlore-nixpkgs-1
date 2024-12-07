From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.langgraph-sdk: 0.1.35 -> 0.1.43
Date: Sat, 07 Dec 2024 23:47:36 +0000
Message-ID: <362977.patch.598d673d60e9@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/598d673d60e95f10b1b42e5f4c5d166681cba7a2
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langgraph/compare/refs/tags/sdk==0.1.35...sdk==0.1.43

Changelog: https://github.com/langchain-ai/langgraph/releases/tag/sdk==0.1.43
---
 pkgs/development/python-modules/langgraph-sdk/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index e2fa8f480fd8..921f5a77a97d 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-sdk";
-  version = "0.1.35";
+  version = "0.1.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     rev = "refs/tags/sdk==${version}";
-    hash = "sha256-HWUGRoe5S0HPfOEbqUnFYLVrHe3SJtk3U8cy1JON050=";
+    hash = "sha256-mG04V36Aa5Df5pUgr+xWej8i2XYx+O/N61sSzxwN9Go=";
   };
 
   sourceRoot = "${src.name}/libs/sdk-py";
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     orjson
   ];
 
+  disabledTests = [ "test_aevaluate_results" ]; # Compares execution time to magic number
+
   pythonImportsCheck = [ "langgraph_sdk" ];
 
   passthru = {
