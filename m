From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.smolagents: 1.12.0 -> 1.13.0
Date: Wed, 02 Apr 2025 19:41:52 +0000
Message-ID: <395577.patch.8ac965ea4876@nixpkgs.nixlore.dev>
In-Reply-To: <395577@nixpkgs.nixlore.dev>
References: <395577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395577/commits/8ac965ea48766a8d1e606e7f3d98ad635e021fb2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/smolagents/compare/refs/tags/v1.12.0...v1.13.0

Changelog: https://github.com/huggingface/smolagents/releases/tag/vv1.13.0
---
 pkgs/development/python-modules/smolagents/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index b26a14f557c4..cb3e062a0397 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -28,18 +28,19 @@
   torchvision,
   transformers,
   websocket-client,
+  wikipedia-api,
 }:
 
 buildPythonPackage rec {
   pname = "smolagents";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "smolagents";
     tag = "v${version}";
-    hash = "sha256-OgivL7L6IOqIEDHO3JUrxluMZoq768DD3hhUpIh1fac=";
+    hash = "sha256-LZW2MsBowr2ttl3V5J3AlIxZijo++DwT02gBVaXXBXs=";
   };
 
   build-system = [ setuptools ];
@@ -102,6 +103,7 @@ buildPythonPackage rec {
     ipython
     pytest-datadir
     pytestCheckHook
+    wikipedia-api
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "smolagents" ];
@@ -122,6 +124,7 @@ buildPythonPackage rec {
       "test_transformers_message_vl_no_tool"
       "test_transformers_toolcalling_agent"
       "test_visit_webpage"
+      "test_wikipedia_search"
     ]
     ++ lib.optionals stdenv.isDarwin [
       # Missing dependencies
