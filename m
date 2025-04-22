From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.ollama: cleanup, allow networking in darwin sandbox
Date: Tue, 22 Apr 2025 11:52:04 +0000
Message-ID: <400824.patch.3fdb31837b45@nixpkgs.nixlore.dev>
In-Reply-To: <400824@nixpkgs.nixlore.dev>
References: <400824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400824/commits/3fdb31837b453644802a9f0ef05d49bc8ff40ee4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ollama/default.nix         | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index 0a3b6c857cdf..d200e098eecd 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -2,14 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  httpx,
-  pillow,
+
+  # build-system
   poetry-core,
+
+  # dependencies
+  httpx,
   pydantic,
+
+  # tests
+  pillow,
   pytest-asyncio,
   pytest-httpserver,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -17,8 +22,6 @@ buildPythonPackage rec {
   version = "0.4.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama-python";
@@ -47,13 +50,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "ollama" ];
 
-  meta = with lib; {
+  meta = {
     description = "Ollama Python library";
     homepage = "https://github.com/ollama/ollama-python";
     changelog = "https://github.com/ollama/ollama-python/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
