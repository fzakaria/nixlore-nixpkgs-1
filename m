From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.openai: refactor
Date: Tue, 26 Mar 2024 14:17:47 +0000
Message-ID: <299204.patch.87f77d86d586@nixpkgs.nixlore.dev>
In-Reply-To: <299204@nixpkgs.nixlore.dev>
References: <299204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299204/commits/87f77d86d586870492992b28f23c3e913d09b174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai/default.nix         | 50 ++++++++-----------
 1 file changed, 20 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 73170e9c236f..3d58f1aec7ef 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -1,27 +1,23 @@
 { lib
+, anyio
 , buildPythonPackage
+, dirty-equals
+, distro
 , fetchFromGitHub
-, pythonOlder
 , hatchling
-# propagated
 , httpx
-, pydantic
-, typing-extensions
-, anyio
-, distro
-, sniffio
-, cached-property
-, tqdm
-# optional
 , numpy
 , pandas
 , pandas-stubs
-# tests
-, pytestCheckHook
+, pydantic
 , pytest-asyncio
 , pytest-mock
+, pytestCheckHook
+, pythonOlder
 , respx
-, dirty-equals
+, sniffio
+, tqdm
+, typing-extensions
 }:
 
 buildPythonPackage rec {
@@ -29,7 +25,7 @@ buildPythonPackage rec {
   version = "1.14.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7.1";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "openai";
@@ -38,20 +34,18 @@ buildPythonPackage rec {
     hash = "sha256-d2alP0jcpExYezSrxhT/2Dr7hylJBqNfvrXh3+MFa34=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
   ];
 
-  propagatedBuildInputs = [
-    httpx
-    pydantic
-    typing-extensions
+  dependencies = [
     anyio
     distro
+    httpx
+    pydantic
     sniffio
     tqdm
-  ] ++ lib.optionals (pythonOlder "3.8") [
-    cached-property
+    typing-extensions
   ];
 
   passthru.optional-dependencies = {
@@ -62,20 +56,16 @@ buildPythonPackage rec {
     ];
   };
 
-  pythonImportsCheck = [
-    "openai"
-  ];
-
   nativeCheckInputs = [
-    pytestCheckHook
+    dirty-equals
     pytest-asyncio
     pytest-mock
+    pytestCheckHook
     respx
-    dirty-equals
   ];
 
-  pytestFlagsArray = [
-    "-W" "ignore::DeprecationWarning"
+  pythonImportsCheck = [
+    "openai"
   ];
 
   disabledTests = [
@@ -94,10 +84,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python client library for the OpenAI API";
-    mainProgram = "openai";
     homepage = "https://github.com/openai/openai-python";
     changelog = "https://github.com/openai/openai-python/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ malo ];
+    mainProgram = "openai";
   };
 }
