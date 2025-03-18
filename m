From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-anthropic: 0.14.1 -> 0.15.1
Date: Tue, 18 Mar 2025 15:57:02 +0000
Message-ID: <391000.patch.97d154dbdabd@nixpkgs.nixlore.dev>
In-Reply-To: <391000@nixpkgs.nixlore.dev>
References: <391000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391000/commits/97d154dbdabd7111d2a77906496d986cce84bc92
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simonw/llm-anthropic/compare/0.14.1...0.15.1
Changelog: https://github.com/simonw/llm-anthropic/releases/tag/0.15.1

Also remove the explicit updateScript and use the
writableTmpDirAsHomeHook hook for the tmp home directory.
---
 .../python-modules/llm-anthropic/default.nix      | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index 3b8751ba0607..a7377833ff54 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -9,19 +9,19 @@
   pytestCheckHook,
   pytest-asyncio,
   pytest-recording,
-  nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "llm-anthropic";
-  version = "0.14.1";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-anthropic";
     tag = version;
-    hash = "sha256-tKgcag8sBJA4QWunaFyZxkZH0mtc0SS17104YuX1Kac=";
+    hash = "sha256-8bVs3MJteOTCiw7n/4pMf+oXMhsQbCSzUFVQqm2ezcE=";
   };
 
   build-system = [
@@ -30,22 +30,15 @@ buildPythonPackage rec {
   ];
   dependencies = [ anthropic ];
 
-  # Otherwise tests will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
     pytest-recording
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "llm_anthropic" ];
 
-  passthru.updateScript = nix-update-script { };
-
   passthru.tests = {
     llm-plugin = callPackage ./tests/llm-plugin.nix { };
   };
