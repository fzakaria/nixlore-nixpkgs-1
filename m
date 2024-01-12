From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.graphql-relay: relax constraint of graphql-core
Date: Fri, 12 Jan 2024 22:07:48 +0000
Message-ID: <280597.patch.aadbc78077ee@nixpkgs.nixlore.dev>
In-Reply-To: <280597@nixpkgs.nixlore.dev>
References: <280597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280597/commits/aadbc78077ee40f5238406006339d58ba54ce76f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use pythonRelaxDepsHook to remove graphql-core which is constraint to
< 3.3
---
 .../python-modules/graphql-relay/default.nix  | 40 +++++++++++--------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-relay/default.nix b/pkgs/development/python-modules/graphql-relay/default.nix
index ac91b749070d..0c3ed46259b6 100644
--- a/pkgs/development/python-modules/graphql-relay/default.nix
+++ b/pkgs/development/python-modules/graphql-relay/default.nix
@@ -1,30 +1,28 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-
-, pythonOlder
-
-# build
-, poetry-core
-
-# runtime
+, fetchFromGitHub
 , graphql-core
-, typing-extensions
-
-# tests
+, poetry-core
 , pytest-asyncio
 , pytest-describe
 , pytestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "graphql-relay";
   version = "3.2.0";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-H/HFEpg1bkgaC+AJzN/ySYMs5T8wVZwTOPIqDg0XJQw=";
+  src = fetchFromGitHub {
+    owner = "graphql-python";
+    repo = "graphql-relay-py";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Fji5/Yb/nogGvIFeBXs9Plt7QXI2mFnGtQMjaT36mPU=";
   };
 
   # This project doesn't seem to actually need setuptools. To find out why it
@@ -37,8 +35,13 @@ buildPythonPackage rec {
       --replace ', "setuptools>=59,<70"' ""
   '';
 
+  pythonRemoveDeps = [
+    "graphql-core"
+  ];
+
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -53,11 +56,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "graphql_relay" ];
+  pythonImportsCheck = [
+    "graphql_relay"
+  ];
 
   meta = with lib; {
-    description = "A library to help construct a graphql-py server supporting react-relay";
+    description = "Library to help construct a graphql-py server supporting react-relay";
     homepage = "https://github.com/graphql-python/graphql-relay-py/";
+    changelog = "https://github.com/graphql-python/graphql-relay-py/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
