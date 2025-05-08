From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.openapi3: relax and upgrade pydantic
Date: Thu, 08 May 2025 22:44:46 +0000
Message-ID: <405396.patch.369f44081519@nixpkgs.nixlore.dev>
In-Reply-To: <405396@nixpkgs.nixlore.dev>
References: <405396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405396/commits/369f44081519fcc9d0e07b904a06f518534b6c86
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openapi3/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openapi3/default.nix b/pkgs/development/python-modules/openapi3/default.nix
index 1ddd3a9bbfb6..ee4a35dd011c 100644
--- a/pkgs/development/python-modules/openapi3/default.nix
+++ b/pkgs/development/python-modules/openapi3/default.nix
@@ -11,7 +11,7 @@
   uvloop,
   hypercorn,
   starlette,
-  pydantic_1,
+  pydantic,
 }:
 
 buildPythonPackage rec {
@@ -27,9 +27,12 @@ buildPythonPackage rec {
     hash = "sha256-Crn+nRbptRycnWJzH8Tm/BBLcBSRCcNtLX8NoKnSDdA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  # pydantic==1.10.2 only affects checks
+  pythonRelaxDeps = [ "pydantic" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     pyyaml
   ];
@@ -37,7 +40,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
-    pydantic_1
+    pydantic
     uvloop
     hypercorn
     starlette
