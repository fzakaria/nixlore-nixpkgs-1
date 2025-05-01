From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiogram: relax pydantic dependency
Date: Thu, 01 May 2025 19:22:52 +0000
Message-ID: <403401.patch.9f0190f68219@nixpkgs.nixlore.dev>
In-Reply-To: <403401@nixpkgs.nixlore.dev>
References: <403401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403401/commits/9f0190f682199e79b4e4b529766737e499e4a81d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiogram/default.nix        | 42 ++++++++++++-------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
index b27fce427cf3..bb629286b440 100644
--- a/pkgs/development/python-modules/aiogram/default.nix
+++ b/pkgs/development/python-modules/aiogram/default.nix
@@ -1,29 +1,38 @@
 {
   lib,
-  aiodns,
-  aiofiles,
-  aiohttp-socks,
-  aiohttp,
-  aresponses,
-  babel,
   buildPythonPackage,
-  certifi,
   fetchFromGitHub,
-  gitUpdater,
+
+  # build-system
   hatchling,
+
+  # dependencies
+  aiofiles,
+  aiohttp,
+  certifi,
   magic-filter,
-  motor,
-  pycryptodomex,
   pydantic,
+
+  # optional dependencies
+  aiodns,
+  aiohttp-socks,
+  babel,
+  motor,
   pymongo,
+  redis,
+  uvloop,
+
+  # test dependencies
+  aresponses,
+  pycryptodomex,
   pytest-aiohttp,
   pytest-asyncio,
   pytest-lazy-fixture,
   pytestCheckHook,
-  pythonOlder,
   pytz,
-  redis,
-  uvloop,
+
+  # passthru
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -31,8 +40,6 @@ buildPythonPackage rec {
   version = "3.19.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "aiogram";
     repo = "aiogram";
@@ -42,7 +49,10 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "aiohttp" ];
+  pythonRelaxDeps = [
+    "aiohttp"
+    "pydantic"
+  ];
 
   dependencies = [
     aiofiles
