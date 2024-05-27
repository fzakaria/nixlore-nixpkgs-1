From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python311Packages.openapi3: fix nativeCheckInputs typo, fix checkPhase
Date: Mon, 27 May 2024 22:57:18 +0000
Message-ID: <315204.patch.0dee053eb228@nixpkgs.nixlore.dev>
In-Reply-To: <315204@nixpkgs.nixlore.dev>
References: <315204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315204/commits/0dee053eb228a901be9bdc55237246cf90478a86
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openapi3/default.nix       | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openapi3/default.nix b/pkgs/development/python-modules/openapi3/default.nix
index ed2b1d5904aa..1ddd3a9bbfb6 100644
--- a/pkgs/development/python-modules/openapi3/default.nix
+++ b/pkgs/development/python-modules/openapi3/default.nix
@@ -2,11 +2,16 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  fetchPypi,
+  fetchFromGitHub,
   requests,
   pyyaml,
   setuptools,
   pytestCheckHook,
+  pytest-asyncio,
+  uvloop,
+  hypercorn,
+  starlette,
+  pydantic_1,
 }:
 
 buildPythonPackage rec {
@@ -15,9 +20,11 @@ buildPythonPackage rec {
   pyproject = true;
 
   disabled = pythonOlder "3.8";
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ohpJBXPYnKaa2ny+WFrbL8pJZCV/bzod9THxKBVFXSw=";
+  src = fetchFromGitHub {
+    owner = "Dorthu";
+    repo = "openapi3";
+    rev = version;
+    hash = "sha256-Crn+nRbptRycnWJzH8Tm/BBLcBSRCcNtLX8NoKnSDdA=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -27,7 +34,19 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  nativeCheckinputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pydantic_1
+    uvloop
+    hypercorn
+    starlette
+  ];
+
+  disabledTestPaths = [
+    # tests old fastapi behaviour
+    "tests/fastapi_test.py"
+  ];
 
   pythonImportsCheck = [ "openapi3" ];
 
