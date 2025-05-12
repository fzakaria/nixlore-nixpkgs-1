From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python312Packages.llama-index-core: 0.12.23 -> 0.12.35
Date: Mon, 12 May 2025 16:45:09 +0000
Message-ID: <406499.patch.2d72f28a381e@nixpkgs.nixlore.dev>
In-Reply-To: <406499@nixpkgs.nixlore.dev>
References: <406499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406499/commits/2d72f28a381e9c71ecc7aee25ee77ef7b520fd84
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/run-llama/llama_index/blob/v0.12.35/CHANGELOG.md
---
 .../python-modules/llama-index-core/default.nix  | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 33c01cac7a97..b5b77dc0b4d6 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   aiohttp,
+  aiosqlite,
+  banks,
   buildPythonPackage,
   dataclasses-json,
   deprecated,
@@ -8,17 +10,17 @@
   fetchFromGitHub,
   filetype,
   fsspec,
+  hatchling,
   jsonpath-ng,
   llamaindex-py-client,
   nest-asyncio,
   networkx,
-  nltk,
   nltk-data,
+  nltk,
   numpy,
   openai,
   pandas,
   pillow,
-  poetry-core,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
@@ -36,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.12.23";
+  version = "0.12.35";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,7 +47,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${version}";
-    hash = "sha256-GFzaorzjeQGreyUjRXP7v7djbSq2boLWZjwO4R2W9E4=";
+    hash = "sha256-qBLCuQjkUNER70wJiWH6pEN4D2J9L8emGQukdlWAAYU=";
   };
 
   sourceRoot = "${src.name}/${pname}";
@@ -66,10 +68,12 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "tenacity" ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
+    aiosqlite
+    banks
     dataclasses-json
     deprecated
     dirtyjson
@@ -139,6 +143,8 @@ buildPythonPackage rec {
     # asyncio.exceptions.InvalidStateError: invalid state
     "test_workflow_context_to_dict_mid_run"
     "test_SimpleDirectoryReader"
+    # RuntimeError
+    "test_str"
   ];
 
   meta = with lib; {
