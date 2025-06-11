From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pycrdt-websocket: 0.15.5 -> 0.16.0
Date: Wed, 11 Jun 2025 07:57:50 +0000
Message-ID: <415782.patch.972486df19cf@nixpkgs.nixlore.dev>
In-Reply-To: <415782@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782/commits/972486df19cfb4c2458930a455ad5c5ab13c2dac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/jupyter-server/pycrdt-websocket/compare/refs/tags/v0.15.5...refs/tags/0.16.0

Changelog:
https://github.com/jupyter-server/pycrdt-websocket/blob/0.16.0/CHANGELOG.md
---
 .../pycrdt-websocket/default.nix              | 47 ++++---------------
 1 file changed, 8 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index 573c4917bbc5..042f914e3e7b 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -9,19 +9,10 @@
   # dependencies
   anyio,
   pycrdt,
-  sqlite-anyio,
+  pycrdt-store,
 
   # optional-dependencies
   channels,
-
-  # tests
-  httpx-ws,
-  hypercorn,
-  pytest-asyncio,
-  pytestCheckHook,
-  trio,
-  uvicorn,
-  websockets,
 }:
 
 buildPythonPackage rec {
@@ -30,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jupyter-server";
+    owner = "y-crdt";
     repo = "pycrdt-websocket";
     tag = version;
     hash = "sha256-Qux8IxJR1nGbdpGz7RZBKJjYN0qfwfEpd2UDlduOna0=";
@@ -41,43 +32,21 @@ buildPythonPackage rec {
   dependencies = [
     anyio
     pycrdt
-    sqlite-anyio
+    pycrdt-store
   ];
 
   optional-dependencies = {
     django = [ channels ];
   };
 
-  pythonImportsCheck = [ "pycrdt_websocket" ];
-
-  nativeCheckInputs = [
-    httpx-ws
-    hypercorn
-    pytest-asyncio
-    pytestCheckHook
-    trio
-    uvicorn
-    websockets
-  ];
-
-  disabledTests = [
-    # Looking for a certfile
-    # FileNotFoundError: [Errno 2] No such file or directory
-    "test_asgi"
-    "test_yroom_restart"
-  ];
-
-  disabledTestPaths = [
-    # requires nodejs and installed js modules
-    "tests/test_pycrdt_yjs.py"
-  ];
-
-  __darwinAllowLocalNetworking = true;
+  # pycrdt-websocket installs to $out/${python.sitePackages}/pycrdt/websocket, but `pycrdt`' files are not present.
+  # Hence, neither pythonImportsCheck nor pytestCheckPhase work in this derivation.
+  doCheck = false;
 
   meta = {
     description = "WebSocket Connector for pycrdt";
-    homepage = "https://github.com/jupyter-server/pycrdt-websocket";
-    changelog = "https://github.com/jupyter-server/pycrdt-websocket/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/y-crdt/pycrdt-websocket";
+    changelog = "https://github.com/y-crdt/pycrdt-websocket/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     teams = [ lib.teams.jupyter ];
   };
