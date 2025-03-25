From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp: 1.3.0 -> 1.5.0
Date: Tue, 25 Mar 2025 21:32:17 +0000
Message-ID: <393206.patch.ffafad5cc343@nixpkgs.nixlore.dev>
In-Reply-To: <393206@nixpkgs.nixlore.dev>
References: <393206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393206/commits/ffafad5cc343e2aadafe21bb622d197d958cdc8d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 0cd8d583e6b2..654a284178f8 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -10,6 +10,7 @@
   pydantic,
   pydantic-settings,
   pytest-asyncio,
+  pytest-examples,
   pytestCheckHook,
   python-dotenv,
   rich,
@@ -17,21 +18,25 @@
   starlette,
   typer,
   uvicorn,
+  websockets,
 }:
 
 buildPythonPackage rec {
   pname = "mcp";
-  version = "1.3.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-DbRXD4o/uFfpGvrux8lm7/t2utdFDEFg2G7CiraCJd0=";
+    hash = "sha256-Z2NN6k4mD6NixDON1MUOELpBZW9JvMvFErcCbFPdg2o=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "uv-dynamic-versioning"' "" \
+      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
     substituteInPlace tests/client/test_stdio.py \
       --replace '/usr/bin/tee' '${lib.getExe' coreutils "tee"}'
   '';
@@ -61,18 +66,24 @@ buildPythonPackage rec {
     rich = [
       rich
     ];
+    ws = [
+      websockets
+    ];
   };
 
   pythonImportsCheck = [ "mcp" ];
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-examples
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTests = [
     # attempts to run the package manager uv
     "test_command_execution"
+    # performance-dependent test
+    "test_messages_are_executed_concurrently"
   ];
 
   __darwinAllowLocalNetworking = true;
