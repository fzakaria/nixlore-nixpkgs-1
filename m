From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyixapi: refactor
Date: Wed, 11 Sep 2024 09:17:59 +0000
Message-ID: <341163.patch.11430482fe22@nixpkgs.nixlore.dev>
In-Reply-To: <341163@nixpkgs.nixlore.dev>
References: <341163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341163/commits/11430482fe22188ac779c3e0e8e9e9e3aeaa0d04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable tests
- relax pyjwt
---
 .../python-modules/pyixapi/default.nix        | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyixapi/default.nix b/pkgs/development/python-modules/pyixapi/default.nix
index 3a051450c5dc..50c825dcc959 100644
--- a/pkgs/development/python-modules/pyixapi/default.nix
+++ b/pkgs/development/python-modules/pyixapi/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   poetry-core,
-  requests,
   pyjwt,
+  pythonOlder,
+  pytestCheckHook,
+  requests,
 }:
 
 buildPythonPackage rec {
@@ -12,24 +14,32 @@ buildPythonPackage rec {
   version = "0.2.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-qkgPBIYv9xzGa29RiPAU3zNhcyutTUX1Vkmpd9YdeJU=";
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "peering-manager";
+    repo = "pyixapi";
+    rev = "refs/tags/${version}";
+    hash = "sha256-IiLjxOtyxGSaItxgEbsF8AER/j4Qe7SP9ZAEPjTiYI4=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [ "pyjwt" ];
+
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     pyjwt
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "pyixapi" ];
 
   meta = with lib; {
+    description = "Python API client library for IX-API";
     homepage = "https://github.com/peering-manager/pyixapi/";
     changelog = "https://github.com/peering-manager/pyixapi/releases/tag/${version}";
-    description = "Python API client library for IX-API";
     license = licenses.asl20;
     maintainers = teams.wdz.members;
   };
