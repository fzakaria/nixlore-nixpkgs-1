From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python313Packages.python-roborock: 2.16.1 -> 2.18.2
Date: Fri, 02 May 2025 15:56:46 +0000
Message-ID: <403659.patch.e5413af49287@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/e5413af4928772737f5172220ae22f5d9df935b7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v2.16.1...refs/tags/v2.18.2

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v2.18.2/CHANGELOG.md
---
 .../python-modules/python-roborock/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index dffbe89f6264..3fff07cf4dd3 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   aiohttp,
+  aiomqtt,
   aioresponses,
   async-timeout,
   buildPythonPackage,
@@ -14,6 +15,7 @@
   poetry-core,
   pycryptodome,
   pycryptodomex,
+  pyrate-limiter,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
@@ -22,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "2.16.1";
+  version = "2.18.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -31,7 +33,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     tag = "v${version}";
-    hash = "sha256-zQlNBQm+dBmw+kydNlqJU1D0KKuywyuNCqm0/BslWi0=";
+    hash = "sha256-7xcw1jNCDapHjH1YVB5NW7jxMyb8Raf8HuTnWf2vdFo=";
   };
 
   postPatch = ''
@@ -45,12 +47,14 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
+    aiomqtt
     async-timeout
     click
     construct
     dacite
     paho-mqtt
     pycryptodome
+    pyrate-limiter
     vacuum-map-parser-roborock
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pycryptodomex ];
 
