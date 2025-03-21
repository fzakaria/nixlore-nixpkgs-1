From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.smolagents: 1.11.0 -> 1.12.0
Date: Fri, 21 Mar 2025 09:31:45 +0000
Message-ID: <391788.patch.a4359d6892b1@nixpkgs.nixlore.dev>
In-Reply-To: <391788@nixpkgs.nixlore.dev>
References: <391788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391788/commits/a4359d6892b12539c04a9d28e70fbe7be4d43a3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/smolagents/compare/refs/tags/v1.11.0...v1.12.0

Changelog: https://github.com/huggingface/smolagents/releases/tag/vv1.12.0
---
 pkgs/development/python-modules/smolagents/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 678f2e9fb46a..61fa37b7f9c0 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -12,9 +12,11 @@
   litellm,
   markdownify,
   mcp,
+  mcpadapt,
   openai,
   pandas,
   pillow,
+  pytest-datadir,
   pytestCheckHook,
   python-dotenv,
   rank-bm25,
@@ -30,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "smolagents";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "smolagents";
     tag = "v${version}";
-    hash = "sha256-6+fI5Zp2UyDgcCUXYT34zumDBqkIeW+TXnRNA+SFoxI=";
+    hash = "sha256-OgivL7L6IOqIEDHO3JUrxluMZoq768DD3hhUpIh1fac=";
   };
 
   build-system = [ setuptools ];
@@ -68,7 +70,7 @@ buildPythonPackage rec {
     litellm = [ litellm ];
     mcp = [
       mcp
-      # mcpadapt
+      mcpadapt
     ];
     # mlx-lm = [ mlx-lm ];
     openai = [ openai ];
@@ -98,6 +100,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     ipython
+    pytest-datadir
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
