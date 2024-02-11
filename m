From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.fschat: fix build
Date: Sun, 11 Feb 2024 19:18:50 +0000
Message-ID: <288121.patch.a69660113aa5@nixpkgs.nixlore.dev>
In-Reply-To: <288121@nixpkgs.nixlore.dev>
References: <288121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288121/commits/a69660113aa5ed25a9edb0a3b0343b7c787c6f47
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fschat/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fschat/default.nix b/pkgs/development/python-modules/fschat/default.nix
index 1d99fcd3e4cc..1e0cefa76c87 100644
--- a/pkgs/development/python-modules/fschat/default.nix
+++ b/pkgs/development/python-modules/fschat/default.nix
@@ -16,6 +16,7 @@
 , tiktoken
 , uvicorn
 , anthropic
+, pythonRelaxDepsHook
 , openai
 , ray
 , wandb
@@ -34,7 +35,7 @@ in
 buildPythonPackage {
   pname = "fschat";
   inherit version;
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lm-sys";
@@ -44,9 +45,14 @@ buildPythonPackage {
   };
 
   nativeBuildInputs = [
+    pythonRelaxDepsHook
     setuptools
   ];
 
+   pythonRelaxDeps = [
+    "pydantic"
+   ];
+
   propagatedBuildInputs = [
     aiohttp
     fastapi
