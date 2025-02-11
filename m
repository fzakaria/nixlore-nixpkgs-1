From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pycrdt-websocket: 0.15.3 -> 0.15.4
Date: Tue, 11 Feb 2025 21:59:49 +0000
Message-ID: <381294.patch.5157d86016b5@nixpkgs.nixlore.dev>
In-Reply-To: <381294@nixpkgs.nixlore.dev>
References: <381294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381294/commits/5157d86016b5eb04bea97f46f220cefdde723824
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter-server/pycrdt-websocket/compare/refs/tags/v0.15.3...v0.15.4

Changelog: https://github.com/jupyter-server/pycrdt-websocket/blob/refs/tags/v0.15.4/CHANGELOG.md
---
 .../python-modules/pycrdt-websocket/default.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index f9a62593a4db..237bacd5b9a9 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -15,6 +15,7 @@
   channels,
 
   # tests
+  cacert,
   httpx-ws,
   hypercorn,
   pytest-asyncio,
@@ -26,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "pycrdt-websocket";
-  version = "0.15.3";
+  version = "0.15.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyter-server";
     repo = "pycrdt-websocket";
     tag = "v${version}";
-    hash = "sha256-VK4nSsxF/FbCnyS1RM/JHCPS0Omj4rvdwjzLNDq2hjk=";
+    hash = "sha256-yDmi8tb7Tq4ro97mFxbPVLwaHhyYKQbnRLB04u2k5xo=";
   };
 
   build-system = [ hatchling ];
@@ -51,13 +52,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pycrdt_websocket" ];
 
   nativeCheckInputs = [
+    cacert
     httpx-ws
     hypercorn
-    pytest-asyncio
     pytestCheckHook
     trio
-    uvicorn
-    websockets
   ];
 
   disabledTestPaths = [
