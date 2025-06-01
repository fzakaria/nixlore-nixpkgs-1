From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysml: 0.1.4 -> 0.1.5
Date: Sun, 01 Jun 2025 06:29:24 +0000
Message-ID: <412840.patch.2ba45c9b7e79@nixpkgs.nixlore.dev>
In-Reply-To: <412840@nixpkgs.nixlore.dev>
References: <412840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412840/commits/2ba45c9b7e79885de76cc1aca55e36c0498f2638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mtdcr/pysml/releases/tag/0.1.5
---
 pkgs/development/python-modules/pysml/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pysml/default.nix b/pkgs/development/python-modules/pysml/default.nix
index bc1a3d841cd5..3e98a1b800ea 100644
--- a/pkgs/development/python-modules/pysml/default.nix
+++ b/pkgs/development/python-modules/pysml/default.nix
@@ -1,36 +1,34 @@
 {
   lib,
   aiohttp,
-  async-timeout,
   bitstring,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  pyserial-asyncio,
+  pyserial-asyncio-fast,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pysml";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "mtdcr";
     repo = "pysml";
     tag = version;
-    hash = "sha256-G4t0cHbJWMmDODeldj064SlKGagOfUnnRiGRwLu1bF0=";
+    hash = "sha256-cJOf+O/Q+CfX26XQixHEZ/+N7+YsoPadxk/0Zeob2f8=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
     aiohttp
-    async-timeout
     bitstring
-    pyserial-asyncio
+    pyserial-asyncio-fast
   ];
 
   # Module has no tests
@@ -41,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for EDL21 smart meters using Smart Message Language (SML)";
     homepage = "https://github.com/mtdcr/pysml";
+    changelog = "https://github.com/mtdcr/pysml/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
