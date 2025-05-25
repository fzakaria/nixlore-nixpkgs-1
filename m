From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mcpo: 0.0.16 -> 0.0.17
Date: Sun, 25 May 2025 16:13:11 +0000
Message-ID: <410836.patch.0423706459f2@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836/commits/0423706459f2ae952d2689f0c7dfa210eaf451f8
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcpo/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcpo/default.nix b/pkgs/development/python-modules/mcpo/default.nix
index 300304aba822..db7d6fbec6a3 100644
--- a/pkgs/development/python-modules/mcpo/default.nix
+++ b/pkgs/development/python-modules/mcpo/default.nix
@@ -15,16 +15,18 @@
   pydantic-core,
   pydantic-settings,
   pyjwt,
+  pytest-asyncio,
   pytestCheckHook,
   python-dotenv,
   pythonOlder,
   typer,
   uvicorn,
+  watchdog,
 }:
 
 buildPythonPackage rec {
   pname = "mcpo";
-  version = "0.0.16";
+  version = "0.0.17";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -33,7 +35,7 @@ buildPythonPackage rec {
     owner = "open-webui";
     repo = "mcpo";
     tag = "v${version}";
-    hash = "sha256-T4eAhPgm1ysf/+ZmqZxAoc0SwQbkl8x8lBGwamMYcpU=";
+    hash = "sha256-oubMRHiG6JbfMI5MYmRt4yNDI8Moi4h7iBZPgkdPGd4=";
   };
 
   build-system = [
@@ -52,9 +54,11 @@ buildPythonPackage rec {
     python-dotenv
     typer
     uvicorn
+    watchdog
   ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
   ];
 
@@ -64,6 +68,7 @@ buildPythonPackage rec {
     description = "Simple, secure MCP-to-OpenAPI proxy server";
     homepage = "https://github.com/open-webui/mcpo/";
     license = lib.licenses.mit;
+    mainProgram = "mcpo";
     maintainers = with lib.maintainers; [ codgician ];
   };
 }
