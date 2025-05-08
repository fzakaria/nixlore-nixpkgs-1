From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.langchain-huggingface: 0.1.2 -> 0.2.0
Date: Thu, 08 May 2025 23:21:27 +0000
Message-ID: <405408.patch.cbb91e846ca6@nixpkgs.nixlore.dev>
In-Reply-To: <405408@nixpkgs.nixlore.dev>
References: <405408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405408/commits/cbb91e846ca6d015541e0dcd1c6a09dba4fa085b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-huggingface%3D%3D0.2.0

diff: https://github.com/langchain-ai/langchain/compare/langchain-huggingface%3D%3D0.1.2...langchain-huggingface%3D%3D0.2.0
---
 .../langchain-huggingface/default.nix              | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index 2cf86baccf0f..d9ef22aee8fb 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -2,10 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nix-update-script,
 
   # build-system
-  poetry-core,
+  pdm-backend,
 
   # dependencies
   huggingface-hub,
@@ -27,23 +26,26 @@
   responses,
   syrupy,
   toml,
+
+  # passthru
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "langchain-huggingface";
-  version = "0.1.2";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-huggingface==${version}";
-    hash = "sha256-ACR+JzKcnYXROGOQe6DlZeqcYd40KlesgXSUOybOT20=";
+    hash = "sha256-TqxssbqqjJV+/ynM2wo3C1aCV6wy0DsvdEuiTvVqNa8=";
   };
 
   sourceRoot = "${src.name}/libs/partners/huggingface";
 
-  build-system = [ poetry-core ];
+  build-system = [ pdm-backend ];
 
   pythonRelaxDeps = [
     # Each component release requests the exact latest core.
@@ -81,7 +83,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "^langchain-huggingface==([0-9.]+)$"
+      "langchain-huggingface==([0-9.]+)"
     ];
   };
 
