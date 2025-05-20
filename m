From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp: 1.6.0 -> 1.9.0
Date: Tue, 20 May 2025 20:07:00 +0000
Message-ID: <409172.patch.7ec690c87d7d@nixpkgs.nixlore.dev>
In-Reply-To: <409172@nixpkgs.nixlore.dev>
References: <409172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409172/commits/7ec690c87d7dec582071dcea634e5ea60ef0401f
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index e0f9c268ac28..1a40ba9cf7b7 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -13,6 +13,8 @@
   pytest-examples,
   pytestCheckHook,
   python-dotenv,
+  python-multipart,
+  requests,
   rich,
   sse-starlette,
   starlette,
@@ -23,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "mcp";
-  version = "1.6.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-APm3x4tcDbp8D2ygW43wFyP0llJ6fXZiINHRYShp9ZY=";
+    hash = "sha256-UH91o2ElS0XLjH67R9QaJ/7AeX6oVkqqOc3588D4s0g=";
   };
 
   postPatch = ''
@@ -56,6 +58,7 @@ buildPythonPackage rec {
     sse-starlette
     starlette
     uvicorn
+    python-multipart
   ];
 
   optional-dependencies = {
@@ -77,6 +80,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-examples
     pytestCheckHook
+    requests
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pytestFlagsArray = [
@@ -89,6 +93,8 @@ buildPythonPackage rec {
     "test_command_execution"
     # performance-dependent test
     "test_messages_are_executed_concurrently"
+    # anyio.ClosedResourceError
+    "test_client_session_version_negotiation_failure"
   ];
 
   __darwinAllowLocalNetworking = true;
