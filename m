From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ollama: 0.4.8 -> 0.5.1
Date: Sat, 31 May 2025 21:28:43 +0000
Message-ID: <412766.patch.af71a50cfaec@nixpkgs.nixlore.dev>
In-Reply-To: <412766@nixpkgs.nixlore.dev>
References: <412766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412766/commits/af71a50cfaecbecc9be6da5eb78c447fb2a6dc81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ollama/ollama-python/releases/tag/v0.5.1
---
 .../python-modules/ollama/default.nix         | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index d200e098eecd..0b60410996ed 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -2,15 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
+  hatchling,
+  hatch-vcs,
   httpx,
   pydantic,
-
-  # tests
   pillow,
   pytest-asyncio,
   pytest-httpserver,
@@ -19,24 +14,22 @@
 
 buildPythonPackage rec {
   pname = "ollama";
-  version = "0.4.8";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama-python";
     tag = "v${version}";
-    hash = "sha256-ZhSbd7Um3+jG3yL3FwCm0lUdi5EQXVjJk0UMLRKeLOQ=";
+    hash = "sha256-XCsBdU8dUJIcfbvwUB6UNP2AhAmBxnk0kiFkOYcd1zY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "0.0.0" "${version}"
-  '';
-
   pythonRelaxDeps = [ "httpx" ];
 
-  build-system = [ poetry-core ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [
     httpx
@@ -54,6 +47,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ollama" ];
 
+  disabledTestPaths = [
+    # Don't test the examples
+    "examples/"
+  ];
+
   meta = {
     description = "Ollama Python library";
     homepage = "https://github.com/ollama/ollama-python";
