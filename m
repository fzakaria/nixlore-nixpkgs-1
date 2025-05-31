From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] python312Packages.llama-index-core: 0.12.42 -> 0.12.44
Date: Sat, 31 May 2025 08:52:08 +0000
Message-ID: <412620.patch.cafd795ebdef@nixpkgs.nixlore.dev>
In-Reply-To: <412620@nixpkgs.nixlore.dev>
References: <412620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412620/commits/cafd795ebdefc423113b69dcaf878260a9c00b77
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/run-llama/llama_index/blob/v0.12.44/CHANGELOG.md
---
 .../python-modules/llama-index-core/default.nix       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index b8b05281601a..1884be89b303 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -12,6 +12,7 @@
   fsspec,
   hatchling,
   jsonpath-ng,
+  llama-index-workflows,
   llamaindex-py-client,
   nest-asyncio,
   networkx,
@@ -38,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.12.42";
+  version = "0.12.44";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -47,7 +48,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${version}";
-    hash = "sha256-mfeeN3/pXm52/QF0mAnfBOLcjA9yU0MgaVlPRtP1pSg=";
+    hash = "sha256-i/aH/PU2e03jy6dWYhrn2QhTrc4UMr7cRGqhkbMbqug=";
   };
 
   sourceRoot = "${src.name}/${pname}";
@@ -66,7 +67,10 @@ buildPythonPackage rec {
     cp -r ${nltk-data.punkt}/tokenizers/punkt/* llama_index/core/_static/nltk_cache/tokenizers/punkt/
   '';
 
-  pythonRelaxDeps = [ "tenacity" ];
+  pythonRelaxDeps = [
+    "setuptools"
+    "tenacity"
+  ];
 
   build-system = [ hatchling ];
 
@@ -80,6 +84,7 @@ buildPythonPackage rec {
     filetype
     fsspec
     jsonpath-ng
+    llama-index-workflows
     llamaindex-py-client
     nest-asyncio
     networkx
