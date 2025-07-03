From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/45] python313Packages.pysml: 0.1.4 -> 0.1.5
Date: Thu, 03 Jul 2025 17:46:17 +0000
Message-ID: <422162.patch.ad1c28eafb66@nixpkgs.nixlore.dev>
In-Reply-To: <422162@nixpkgs.nixlore.dev>
References: <422162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422162/commits/ad1c28eafb66cb3afc1ab894a6008023bdd354cd
X-GitHub-Login: mweinelt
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
