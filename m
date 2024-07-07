From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastapi-cli: unbreak cli
Date: Sun, 07 Jul 2024 17:04:35 +0000
Message-ID: <325312.patch.5bc604dd7d5a@nixpkgs.nixlore.dev>
In-Reply-To: <325312@nixpkgs.nixlore.dev>
References: <325312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325312/commits/5bc604dd7d5acb9247c2a2f2e589a96dbdae81b0
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastapi-cli/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-cli/default.nix b/pkgs/development/python-modules/fastapi-cli/default.nix
index f717ccee0428..273e2a994cee 100644
--- a/pkgs/development/python-modules/fastapi-cli/default.nix
+++ b/pkgs/development/python-modules/fastapi-cli/default.nix
@@ -2,13 +2,13 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pdm-backend
+, rich
 , typer
 , fastapi
 , uvicorn
 
 # checks
 , pytestCheckHook
-, rich
 }:
 
 let self = buildPythonPackage rec {
@@ -25,7 +25,10 @@ let self = buildPythonPackage rec {
 
   build-system = [ pdm-backend ];
 
-  dependencies = [ typer ];
+  dependencies = [
+    rich
+    typer
+  ];
 
   optional-dependencies = {
     standard = [
@@ -40,7 +43,6 @@ let self = buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    rich
   ] ++ optional-dependencies.standard;
 
   # coverage
@@ -51,6 +53,8 @@ let self = buildPythonPackage rec {
   meta = with lib; {
     description = "Run and manage FastAPI apps from the command line with FastAPI CLI";
     homepage = "https://github.com/tiangolo/fastapi-cli";
+    changelog = "https://github.com/tiangolo/fastapi-cli/releases/tag/${version}";
+    mainProgram = "fastapi";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
