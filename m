From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python313Packages.deebot-client: 10.1.0 -> 11.0.0
Date: Tue, 21 Jan 2025 00:10:16 +0000
Message-ID: <375408.patch.51f08bc0c7b1@nixpkgs.nixlore.dev>
In-Reply-To: <375408@nixpkgs.nixlore.dev>
References: <375408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375408/commits/51f08bc0c7b1a6bffa31dd08eb51a497ce4809d5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DeebotUniverse/client.py/releases/tag/11.0.0
---
 .../python-modules/deebot-client/default.nix  | 32 +++++++++++++++----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 93aaad9c0d7b..2260e5ce30a7 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -7,21 +7,22 @@
   defusedxml,
   docker,
   fetchFromGitHub,
-  hatch-vcs,
-  hatchling,
   numpy,
   pillow,
+  pkg-config,
   pycountry,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  rustPlatform,
   svg-py,
   testfixtures,
+  xz,
 }:
 
 buildPythonPackage rec {
   pname = "deebot-client";
-  version = "10.1.0";
+  version = "11.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -30,7 +31,12 @@ buildPythonPackage rec {
     owner = "DeebotUniverse";
     repo = "client.py";
     tag = version;
-    hash = "sha256-qnXDr8+e13/VMFhFBbQJPdct5MjHwcBkLl+fo8xaEgY=";
+    hash = "sha256-G8NLirz81+b2YJBvxmfCEPpy2M9MMvs3n6JmdXR+3oc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit pname version src;
+    hash = "sha256-9rXd5FFR+Ma0LJfKXwkDqZp096PA34V7TzPe/tahE7c=";
   };
 
   pythonRelaxDeps = [
@@ -38,9 +44,17 @@ buildPythonPackage rec {
     "defusedxml"
   ];
 
-  build-system = [
-    hatch-vcs
-    hatchling
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    xz
   ];
 
   dependencies = [
@@ -61,6 +75,10 @@ buildPythonPackage rec {
     testfixtures
   ];
 
+  preCheck = ''
+    rm -rf deebot_client
+  '';
+
   pythonImportsCheck = [ "deebot_client" ];
 
   disabledTests = [
