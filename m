From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.vallox-websocket-api: 3.3.0 -> 4.0.0
Date: Sat, 04 Nov 2023 10:25:21 +0000
Message-ID: <265430.patch.208247d86dfc@nixpkgs.nixlore.dev>
In-Reply-To: <265430@nixpkgs.nixlore.dev>
References: <265430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265430/commits/208247d86dfc7cbcb7072026d772f919b4e19b80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yozik04/vallox_websocket_api/compare/refs/tags/3.3.0...4.0.0

Changelog: https://github.com/yozik04/vallox_websocket_api/releases/tag/4.0.0
---
 .../vallox-websocket-api/default.nix          | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/vallox-websocket-api/default.nix b/pkgs/development/python-modules/vallox-websocket-api/default.nix
index 48fae161b20c..3fcbb48911bc 100644
--- a/pkgs/development/python-modules/vallox-websocket-api/default.nix
+++ b/pkgs/development/python-modules/vallox-websocket-api/default.nix
@@ -1,26 +1,27 @@
 { lib
+, aiohttp
 , buildPythonPackage
-, pythonOlder
-, fetchFromGitHub
-, setuptools
 , construct
-, websockets
+, fetchFromGitHub
 , pytest-asyncio
 , pytestCheckHook
+, pythonOlder
+, setuptools
+, websockets
 }:
 
 buildPythonPackage rec {
   pname = "vallox-websocket-api";
-  version = "3.3.0";
-  format = "pyproject";
+  version = "4.0.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "yozik04";
     repo = "vallox_websocket_api";
     rev = "refs/tags/${version}";
-    hash = "sha256-wlkb6aa2UtqjrbNA26TUH+ZKvOM64An+lol+MCdQh3U=";
+    hash = "sha256-QLJnULAfYsDxwJENi8i/0wgmtlk7M929fCwTELONX1M=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    aiohttp
     construct
     websockets
   ];
@@ -37,12 +39,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "vallox_websocket_api" ];
+  pythonImportsCheck = [
+    "vallox_websocket_api"
+  ];
 
-  meta = {
+  meta = with lib; {
     description = "Async API for Vallox ventilation units";
     homepage = "https://github.com/yozik04/vallox_websocket_api";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    changelog = "https://github.com/yozik04/vallox_websocket_api/releases/tag/${version}";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ dotlambda ];
   };
 }
