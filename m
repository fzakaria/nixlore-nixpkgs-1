From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] change to new version and trying to resolve comments
Date: Wed, 12 Feb 2025 13:47:46 +0000
Message-ID: <381460.patch.6d6a957e355b@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/6d6a957e355b6c31e1175298da453c578fff8598
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/posting/default.nix        | 55 +++++++++++++------
 1 file changed, 39 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index f2b5b2d24a1d..cb12ca5be9ab 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -1,7 +1,30 @@
-{ pkgs ? import <nixpkgs> {} }: let
-  python3Packages = pkgs.python3Packages;
+{
+  buildPythonPackage,
+  hatchling,
+  pkgs,
+  fetchFromGitHub,
+  python3Packages,
+}: let
+  openapi-pydantic = buildPythonPackage rec {
+    pname = "openapi_pydantic";
+    version = "0.5.0";
 
-  textual-0_86_2 = python3Packages.buildPythonPackage rec {
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-pI+I4pBKBW4e9tRyjPsvNqoyE84ZT7CfwEJZuQBxZfA=";
+    };
+
+    propagatedBuildInputs = with python3Packages; [
+      pydantic
+    ];
+
+    pyproject = true;
+    nativeBuildInputs = with python3Packages; [
+      poetry-core
+    ];
+  };
+
+  textual-2_1_2 = buildPythonPackage rec {
     pname = "textual";
     version = "2.1.2";
 
@@ -41,17 +64,17 @@
       hatchling
     ];
   };
+in
+  buildPythonPackage rec {
+    pname = "posting";
+    version = "2.5.4";
 
-in python3Packages.buildPythonPackage rec {
-  pname = "posting";
-  version = "2.3.0";
-
-  src = python3Packages.fetchFromGitHub {
-    owner = "darrenburns";
-    repo = "posting";
-    rev = version;
-    sha256 = "sha256-lL85gJxFw8/e8Js+UCE9VxBMcmWRUkHh8Cq5wTC93KA=";
-  };
+    src = fetchFromGitHub {
+      owner = "darrenburns";
+      repo = "posting";
+      rev = version;
+      sha256 = "sha256-6nFQSGCdmR4qZuleiY0xh76WgBIjs9OZtfpc16b4iws=";
+    };
 
     nativeBuildInputs = [
       hatchling
@@ -76,9 +99,9 @@ in python3Packages.buildPythonPackage rec {
       typer
     ];
 
-  format = "pyproject";
-  doCheck = false;
-  pythonImportsCheck = ["posting"];
+    pyproject = true;
+    doCheck = true;
+    pythonImportsCheck = ["posting"];
 
     meta = with pkgs.lib; {
       description = "Command-line HTTP client";
