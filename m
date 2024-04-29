From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python312Packages.instructor: 0.6.8 -> 1.2.3
Date: Mon, 29 Apr 2024 08:20:30 +0000
Message-ID: <307684.patch.5e4612950528@nixpkgs.nixlore.dev>
In-Reply-To: <307684@nixpkgs.nixlore.dev>
References: <307684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307684/commits/5e4612950528fc43057630a821c8e6a3cfdd6646
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jxnl/instructor/compare/refs/tags/0.6.8...1.2.3

Changelog: https://github.com/jxnl/instructor/releases/tag/v1.2.3
---
 .../python-modules/instructor/default.nix     | 68 ++++++++++++++++---
 1 file changed, 60 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index 0370c356d9fc..4863ccc52cd3 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -1,24 +1,53 @@
 { lib
-, python3
-, fetchPypi
+, aiohttp
+, anthropic
 , buildPythonPackage
+, docstring-parser
+, fetchFromGitHub
+, openai
+, poetry-core
+, pydantic
+, pytest-examples
+, pytest-asyncio
+, pytestCheckHook
+, fastapi
+, diskcache
+, redis
+, pythonOlder
+, pythonRelaxDepsHook
+, rich
+, tenacity
+, typer
 }:
 
 buildPythonPackage rec {
   pname = "instructor";
-  version = "0.6.8";
+  version = "1.2.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-4mHXPes1NdYu53XEN7gq626cKy9ju1M7U6n6akfbuVo=";
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "jxnl";
+    repo = "instructor";
+    rev = "refs/tags/${version}";
+    hash = "sha256-LmorlFKIG7iPAK4pDbQqjxjiwB1md3u52B4u5WlqqTk=";
   };
 
+  pythonRelaxDeps = [
+    "docstring-parser"
+    "pydantic"
+  ];
+
+  build-system = [
+    poetry-core
+  ];
+
   nativeBuildInputs = [
-    python3.pkgs.poetry-core
+    pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = [
     aiohttp
     docstring-parser
     openai
@@ -28,8 +57,31 @@ buildPythonPackage rec {
     typer
   ];
 
+  nativeCheckInputs = [
+    anthropic
+    fastapi
+    redis
+    diskcache
+    pytest-asyncio
+    pytest-examples
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "instructor" ];
 
+  disabledTests = [
+    # Tests require OpenAI API key
+    "test_partial"
+    "successfully"
+  ];
+
+  disabledTestPaths = [
+    # Tests require OpenAI API key
+    "tests/test_distil.py"
+    "tests/test_new_client.py"
+    "tests/llm/"
+  ];
+
   meta = with lib; {
     description = "Structured outputs for llm";
     homepage = "https://github.com/jxnl/instructor";
