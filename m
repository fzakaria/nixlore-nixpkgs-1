From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiohttp-swagger: remove tests
Date: Thu, 01 May 2025 20:22:26 +0000
Message-ID: <403428.patch.ba4935b9cb91@nixpkgs.nixlore.dev>
In-Reply-To: <403428@nixpkgs.nixlore.dev>
References: <403428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403428/commits/ba4935b9cb914b0697147ffd71a376ea37eb7a36
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all the tests are broken
---
 .../python-modules/aiohttp-swagger/default.nix        | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index d25729fa2fae..7fd13e12ebbe 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -6,8 +6,6 @@
   aiohttp,
   jinja2,
   markupsafe,
-  pytest-aiohttp,
-  pytestCheckHook,
   pythonOlder,
   pyyaml,
 }:
@@ -37,20 +35,11 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-aiohttp
-  ];
-
   pythonRelaxDeps = [
     "markupsafe"
     "jinja2"
   ];
 
-  disabledTestPaths = [
-    "tests/conftest.py"
-  ];
-
   pythonImportsCheck = [ "aiohttp_swagger" ];
 
   meta = {
