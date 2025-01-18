From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python312Packages.nbclient: 0.10.0 -> 0.10.2
Date: Sat, 18 Jan 2025 09:01:44 +0000
Message-ID: <374760.patch.52ce6c287731@nixpkgs.nixlore.dev>
In-Reply-To: <374760@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760/commits/52ce6c2877317a88d4827c0c9b9b511d467b1f9b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter/nbclient/compare/refs/tags/v0.10.0...v0.10.2
---
 .../python-modules/nbclient/default.nix       | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
index 809b5af89c17..a6be3e24a047 100644
--- a/pkgs/development/python-modules/nbclient/default.nix
+++ b/pkgs/development/python-modules/nbclient/default.nix
@@ -1,15 +1,14 @@
 {
-  async-generator,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
   ipykernel,
   ipywidgets,
   jupyter-client,
+  jupyter-core,
   lib,
   nbconvert,
   nbformat,
-  nest-asyncio,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
@@ -21,26 +20,25 @@
 let
   nbclient = buildPythonPackage rec {
     pname = "nbclient";
-    version = "0.10.0";
-    format = "pyproject";
+    version = "0.10.2";
+    pyproject = true;
 
-    disabled = pythonOlder "3.7";
+    disabled = pythonOlder "3.9";
 
     src = fetchFromGitHub {
       owner = "jupyter";
       repo = pname;
       tag = "v${version}";
-      hash = "sha256-8OLkpwX4Gpam9VSFUtNS41Ypxe4+2yN3ng6iVY9DSqY=";
+      hash = "sha256-+qSed6yy4YVZ25GigNTap+kMaoDiMYSJO85wurbzeDs=";
     };
 
-    nativeBuildInputs = [ hatchling ];
+    build-system = [ hatchling ];
 
-    propagatedBuildInputs = [
-      async-generator
-      traitlets
-      nbformat
-      nest-asyncio
+    dependencies = [
       jupyter-client
+      jupyter-core
+      nbformat
+      traitlets
     ];
 
     # circular dependencies if enabled by default
@@ -66,11 +64,11 @@ let
       });
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/jupyter/nbclient";
       description = "Client library for executing notebooks";
       mainProgram = "jupyter-execute";
-      license = licenses.bsd3;
+      license = lib.licenses.bsd3;
       maintainers = [ ];
     };
   };
