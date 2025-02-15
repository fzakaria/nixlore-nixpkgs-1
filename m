From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.langchain-openai: 0.3.1 -> 0.3.5
Date: Sat, 15 Feb 2025 02:38:01 +0000
Message-ID: <382206.patch.2a4103d4ba75@nixpkgs.nixlore.dev>
In-Reply-To: <382206@nixpkgs.nixlore.dev>
References: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206/commits/2a4103d4ba7517290919699e588752c74d327eb0
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-openai==0.3.1...langchain-openai==0.3.5

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-openai==0.3.5
---
 .../python-modules/langchain-openai/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 14530258f51a..9cbbaabf86eb 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  pdm-backend,
 
   # dependencies
   langchain-core,
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "0.3.1";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-WvHSeWdBuxbfMNmfoNMzEbhJ5rirQ4JwlWUa0Tgrlrg=";
+    hash = "sha256-we9LPZeR/eIr+4uDXbBlTm43iapC+MCB0BrbH49Uknw=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
       --replace-fail "--cov=langchain_openai" ""
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [ pdm-backend ];
 
   dependencies = [
     langchain-core
