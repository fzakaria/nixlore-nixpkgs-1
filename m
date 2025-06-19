From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mcp-server: fix pythonImportsCheck, removed unused input
Date: Thu, 19 Jun 2025 03:59:44 +0000
Message-ID: <418043.patch.b5aeb79d8aa8@nixpkgs.nixlore.dev>
In-Reply-To: <418043@nixpkgs.nixlore.dev>
References: <418043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418043/commits/b5aeb79d8aa8a28c3f58f6726f227169ee0a3da2
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-mcp-server/default.nix           | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
index c97b4e37bb04..225473cd7d23 100644
--- a/pkgs/development/python-modules/django-mcp-server/default.nix
+++ b/pkgs/development/python-modules/django-mcp-server/default.nix
@@ -8,11 +8,6 @@
   mcp,
   uritemplate,
   poetry-core,
-  pytestCheckHook,
-  pytest,
-  httpx,
-  asgiref,
-  anyio,
 }:
 
 buildPythonPackage rec {
@@ -42,7 +37,7 @@ buildPythonPackage rec {
     export DJANGO_SETTINGS_MODULE=mcpexample.mcpexample.settings
   '';
 
-  pythonImportsCheck = "mcp_server";
+  pythonImportsCheck = [ "mcp_server" ];
 
   doCheck = false; # Needs to run both test server and client simultaneously
 
