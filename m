From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.smolagents: 1.13.0 -> 1.16.1
Date: Sat, 24 May 2025 21:42:29 +0000
Message-ID: <410636.patch.daeba3186a9b@nixpkgs.nixlore.dev>
In-Reply-To: <410636@nixpkgs.nixlore.dev>
References: <410636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410636/commits/daeba3186a9b96aeb49998ec00736aed2abbe8b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/huggingface/smolagents/releases/tag/v1.16.1
---
 .../python-modules/smolagents/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index c7a795e44ee1..f89b1a595f62 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   accelerate,
   buildPythonPackage,
+  boto3,
   docker,
   duckduckgo-search,
   fetchFromGitHub,
@@ -33,21 +34,19 @@
 
 buildPythonPackage rec {
   pname = "smolagents";
-  version = "1.13.0";
+  version = "1.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "smolagents";
     tag = "v${version}";
-    hash = "sha256-LZW2MsBowr2ttl3V5J3AlIxZijo++DwT02gBVaXXBXs=";
+    hash = "sha256-4G55fASE8D4UfqO7/j+2VjqdQ8FxFPLkYO2pl5sSlxw=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "pillow"
-  ];
+  pythonRelaxDeps = [ "pillow" ];
 
   dependencies = [
     duckduckgo-search
@@ -63,6 +62,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     audio = [ soundfile ];
+    bedrock = [ boto3 ];
     docker = [
       docker
       websocket-client
@@ -118,9 +118,10 @@ buildPythonPackage rec {
       "test_ddgs_with_kwargs"
       "test_e2b_executor_instantiation"
       "test_flatten_messages_as_text_for_all_models"
-      "test_from_mcp"
+      "mcp"
       "test_import_smolagents_without_extras"
       "test_vision_web_browser_main"
+      "test_multiple_servers"
       # Tests require network access
       "test_agent_type_output"
       "test_call_different_providers_without_key"
