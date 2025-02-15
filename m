From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.langchain-core: 0.3.31 -> 0.3.35
Date: Sat, 15 Feb 2025 02:37:56 +0000
Message-ID: <382206.patch.23fa51cef1e6@nixpkgs.nixlore.dev>
In-Reply-To: <382206@nixpkgs.nixlore.dev>
References: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206/commits/23fa51cef1e6c82d4f3919356ad034923e14b8f5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-core==0.3.31...langchain-core==0.3.35

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.35
---
 .../python-modules/langchain-core/default.nix   | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index d1a5c9f77b64..ef6e79ac0220 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -5,19 +5,17 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  pdm-backend,
 
   # dependencies
   jsonpatch,
   langsmith,
   packaging,
+  pydantic,
   pyyaml,
   tenacity,
   typing-extensions,
 
-  # optional-dependencies
-  pydantic,
-
   # tests
   freezegun,
   grandalf,
@@ -37,19 +35,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "0.3.31";
+  version = "0.3.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${version}";
-    hash = "sha256-u+Za7NtXVP0Mg6K65CuRLx8OrVpBXEe1ayP0uMUNJG4=";
+    hash = "sha256-bwNSeXQJsfbc4c8mSd0GtlVsQ/HRilNiyP6XLcEzL20=";
   };
 
   sourceRoot = "${src.name}/libs/core";
 
-  build-system = [ poetry-core ];
+  build-system = [ pdm-backend ];
 
   pythonRelaxDeps = [ "tenacity" ];
 
@@ -57,15 +55,12 @@ buildPythonPackage rec {
     jsonpatch
     langsmith
     packaging
+    pydantic
     pyyaml
     tenacity
     typing-extensions
   ];
 
-  optional-dependencies = {
-    pydantic = [ pydantic ];
-  };
-
   pythonImportsCheck = [ "langchain_core" ];
 
   # avoid infinite recursion
