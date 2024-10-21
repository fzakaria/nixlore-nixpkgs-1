From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.httpx-ws: refactor
Date: Mon, 21 Oct 2024 20:37:24 +0000
Message-ID: <350340.patch.0fdd9ce1b634@nixpkgs.nixlore.dev>
In-Reply-To: <350340@nixpkgs.nixlore.dev>
References: <350340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350340/commits/0fdd9ce1b63413a7ff7bb96f68b09bd6d5f541c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-ws/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-ws/default.nix b/pkgs/development/python-modules/httpx-ws/default.nix
index a6e84317d62c..6150c2d09b54 100644
--- a/pkgs/development/python-modules/httpx-ws/default.nix
+++ b/pkgs/development/python-modules/httpx-ws/default.nix
@@ -1,17 +1,17 @@
 {
   lib,
+  anyio,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   hatchling,
-  anyio,
   httpcore,
   httpx,
-  wsproto,
   pytestCheckHook,
+  pythonOlder,
   starlette,
   trio,
   uvicorn,
+  wsproto,
 }:
 
 buildPythonPackage rec {
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   version = "0.6.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "frankie567";
@@ -46,8 +46,6 @@ buildPythonPackage rec {
     wsproto
   ];
 
-  pythonImportsCheck = [ "httpx_ws" ];
-
   nativeCheckInputs = [
     pytestCheckHook
     starlette
@@ -55,6 +53,8 @@ buildPythonPackage rec {
     uvicorn
   ];
 
+  pythonImportsCheck = [ "httpx_ws" ];
+
   disabledTestPaths = [
     # hang
     "tests/test_api.py"
@@ -63,6 +63,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "WebSocket support for HTTPX";
     homepage = "https://github.com/frankie567/httpx-ws";
+    changelog = "https://github.com/frankie567/httpx-ws/releases/tag/v${version}";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
