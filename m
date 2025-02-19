From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioguardian: 2023.12.0 -> 2025.02.0
Date: Wed, 19 Feb 2025 09:42:32 +0000
Message-ID: <383294.patch.d4cb7bdf47ec@nixpkgs.nixlore.dev>
In-Reply-To: <383294@nixpkgs.nixlore.dev>
References: <383294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383294/commits/d4cb7bdf47ecb3d96a35c2dcfb0a84fefbbd1288
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: bachya/aioguardian@refs/tags/2023.12.0...2025.02.0

Changelog: https://github.com/bachya/aioguardian/releases/tag/2025.02.0
---
 .../python-modules/aioguardian/default.nix    | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aioguardian/default.nix b/pkgs/development/python-modules/aioguardian/default.nix
index db71a552bdc2..6b20a14f4043 100644
--- a/pkgs/development/python-modules/aioguardian/default.nix
+++ b/pkgs/development/python-modules/aioguardian/default.nix
@@ -1,43 +1,50 @@
 {
   lib,
   aiohttp,
-  async-timeout,
   asyncio-dgram,
   buildPythonPackage,
   certifi,
-  docutils,
   fetchFromGitHub,
+  frozenlist,
   poetry-core,
   pytest-aiohttp,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
   voluptuous,
+  typing-extensions,
+  yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aioguardian";
-  version = "2023.12.0";
+  version = "2025.02.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "aioguardian";
     tag = version;
-    hash = "sha256-7fY8+aAxlDtOBLu8SadY5qiH6+RvxnFpOw1RXTonP2o=";
+    hash = "sha256-RoVD2O/OAk4l96kYEq7ZM/2QuckcPxDluf1MT4HdKc4=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [
+    "asyncio_dgram"
+    "typing-extensions"
+  ];
+
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
-    async-timeout
     asyncio-dgram
     certifi
-    docutils
+    frozenlist
     voluptuous
+    typing-extensions
+    yarl
   ];
 
   nativeCheckInputs = [
