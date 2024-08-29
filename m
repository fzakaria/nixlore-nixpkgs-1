From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pycrdt-websocket: 0.14.1 -> 0.14.2
Date: Thu, 29 Aug 2024 16:45:52 +0000
Message-ID: <338225.patch.8f08255905ff@nixpkgs.nixlore.dev>
In-Reply-To: <338225@nixpkgs.nixlore.dev>
References: <338225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338225/commits/8f08255905ffe78438a19ccd5df8626c42761a38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pycrdt-websocket/default.nix              | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index 9f69727808a1..3d7d3d45a19e 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -1,17 +1,25 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   pythonOlder,
+  fetchFromGitHub,
+
+  # build-system
   hatchling,
+
+  # dependencies
   anyio,
+  pycrdt,
+  sqlite-anyio,
+
+  # optional-dependencies
   channels,
+
+  # tests
   httpx-ws,
   hypercorn,
-  pycrdt,
   pytest-asyncio,
   pytestCheckHook,
-  sqlite-anyio,
   trio,
   uvicorn,
   websockets,
@@ -19,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "pycrdt-websocket";
-  version = "0.14.1";
+  version = "0.14.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +36,7 @@ buildPythonPackage rec {
     owner = "jupyter-server";
     repo = "pycrdt-websocket";
     rev = "refs/tags/v${version}";
-    hash = "sha256-lQ8ZYzFKdVvIEp38WztOWFpJhi4LtA8ODpAFgSZVpU8=";
+    hash = "sha256-YsAeEUFxCwu7KA2d83J/rb1IlZTQZZecHJAewh+TqWs=";
   };
 
   build-system = [ hatchling ];
@@ -62,11 +70,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "WebSocket Connector for pycrdt";
     homepage = "https://github.com/jupyter-server/pycrdt-websocket";
     changelog = "https://github.com/jupyter-server/pycrdt-websocket/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = teams.jupyter.members;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.jupyter.members;
   };
 }
