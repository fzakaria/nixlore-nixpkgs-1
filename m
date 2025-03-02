From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/61] python313Packages.pysmartthings: 0.7.8 -> 2.5.0
Date: Sun, 02 Mar 2025 20:03:58 +0000
Message-ID: <386461.patch.410d05c41aee@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/410d05c41aeed1feb63e5ff99210405d04a5ff1d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/andrewsayre/pysmartthings/releases/tag/v1.0.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v1.1.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v1.2.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.0.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.0.1
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.1.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.2.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.3.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.4.0
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.4.1
https://github.com/andrewsayre/pysmartthings/releases/tag/v2.5.0
---
 .../python-modules/pysmartthings/default.nix  | 41 ++++++++++++-------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
index dfcfeb1755c8..77dbce1895c9 100644
--- a/pkgs/development/python-modules/pysmartthings/default.nix
+++ b/pkgs/development/python-modules/pysmartthings/default.nix
@@ -1,40 +1,51 @@
 {
   lib,
   aiohttp,
+  aioresponses,
+  aiosseclient,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
+  orjson,
+  poetry-core,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
+  syrupy,
+  yarl,
 }:
 
 buildPythonPackage rec {
   pname = "pysmartthings";
-  version = "0.7.8";
-  format = "setuptools";
+  version = "2.5.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "andrewsayre";
-    repo = pname;
-    rev = version;
-    hash = "sha256-r+f2+vEXJdQGDlbs/MhraFgEmsAf32PU282blLRLjzc=";
+    repo = "pysmartthings";
+    rev = "v${version}";
+    hash = "sha256-0D0si3VBGtnQ8+kUKiquPo/IJXeBgR7SFc/1nxhiPvw=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "aiohttp>=3.8.0,<4.0.0" "aiohttp<=4.0.0"
-  '';
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ aiohttp ];
-
-  # https://github.com/andrewsayre/pysmartthings/issues/80
-  doCheck = lib.versionOlder aiohttp.version "3.9.0";
+  dependencies = [
+    aiohttp
+    aiosseclient
+    mashumaro
+    orjson
+    yarl
+  ];
 
   nativeCheckInputs = [
+    aioresponses
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
+    syrupy
   ];
 
   pythonImportsCheck = [ "pysmartthings" ];
@@ -42,7 +53,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for interacting with the SmartThings cloud API";
     homepage = "https://github.com/andrewsayre/pysmartthings";
-    changelog = "https://github.com/andrewsayre/pysmartthings/releases/tag/${version}";
+    changelog = "https://github.com/andrewsayre/pysmartthings/releases/tag/v${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
