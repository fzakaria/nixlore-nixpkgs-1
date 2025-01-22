From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.langchain-community: 0.3.6 -> 0.3.15
Date: Wed, 22 Jan 2025 12:28:15 +0000
Message-ID: <375812.patch.200fb0b079d1@nixpkgs.nixlore.dev>
In-Reply-To: <375812@nixpkgs.nixlore.dev>
References: <375812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375812/commits/200fb0b079d146156a417e3d5efb9a9af1b40218
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-community==0.3.6...langchain-community==0.3.15

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-community==0.3.15
---
 .../python-modules/langchain-community/default.nix   | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 76027e60bdb9..3e5755df0747 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -9,8 +9,9 @@
   # dependencies
   aiohttp,
   dataclasses-json,
-  langchain-core,
+  httpx-sse,
   langchain,
+  langchain-core,
   langsmith,
   pydantic-settings,
   pyyaml,
@@ -38,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.3.6";
+  version = "0.3.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
-    tag = "langchain-core==${version}";
-    hash = "sha256-ACR+JzKcnYXROGOQe6DlZeqcYd40KlesgXSUOybOT20=";
+    tag = "langchain-community==${version}";
+    hash = "sha256-2/Zrl/wED/zm1m+NqgAD4AdrEh/LjFOeQoOSSM05e+s=";
   };
 
   sourceRoot = "${src.name}/libs/community";
@@ -61,8 +62,9 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     dataclasses-json
-    langchain-core
+    httpx-sse
     langchain
+    langchain-core
     langsmith
     pydantic-settings
     pyyaml
