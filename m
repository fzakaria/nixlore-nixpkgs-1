From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Revert "python3Packages.langgraph-sdk: 0.1.43 -> 2.0.13"
Date: Fri, 07 Feb 2025 05:45:33 +0000
Message-ID: <379998.patch.052ec593355c@nixpkgs.nixlore.dev>
In-Reply-To: <379998@nixpkgs.nixlore.dev>
References: <379998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379998/commits/052ec593355c0add5ab5225dfbe6dec62d30b2bc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e62139fce2ef3662107f0d4746f6913359733c4c.
---
 pkgs/development/python-modules/langgraph-sdk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index 7c1fa3bee215..696030652f99 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-sdk";
-  version = "2.0.13";
+  version = "0.1.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
-    tag = "checkpointpostgres==${version}";
-    hash = "sha256-Vz2ZoikEZuMvt3j9tvBIcXCwWSrCV8MI7x9PIHodl8Y=";
+    tag = "sdk==${version}";
+    hash = "sha256-mG04V36Aa5Df5pUgr+xWej8i2XYx+O/N61sSzxwN9Go=";
   };
 
   sourceRoot = "${src.name}/libs/sdk-py";
@@ -59,7 +59,7 @@ buildPythonPackage rec {
   meta = {
     description = "SDK for interacting with the LangGraph Cloud REST API";
     homepage = "https://github.com/langchain-ai/langgraphtree/main/libs/sdk-py";
-    changelog = "https://github.com/langchain-ai/langgraph/releases/tag/sdk==${src.tag}";
+    changelog = "https://github.com/langchain-ai/langgraph/releases/tag/sdk==${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sarahec ];
   };
