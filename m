From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nextcord: depends on setuptools
Date: Sat, 09 Nov 2024 19:16:56 +0000
Message-ID: <354833.patch.9b83f4c1249f@nixpkgs.nixlore.dev>
In-Reply-To: <354833@nixpkgs.nixlore.dev>
References: <354833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354833/commits/9b83f4c1249fe7d9dcd136089af0e930e1f9d9d4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses pkg_resources.
---
 pkgs/development/python-modules/nextcord/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nextcord/default.nix b/pkgs/development/python-modules/nextcord/default.nix
index 83b34084a0a5..d9c1fcc82742 100644
--- a/pkgs/development/python-modules/nextcord/default.nix
+++ b/pkgs/development/python-modules/nextcord/default.nix
@@ -13,13 +13,13 @@
   faust-cchardet,
   orjson,
   pynacl,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nextcord";
   version = "2.6.1";
-
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -38,13 +38,18 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     aiodns
     aiohttp
     brotli
     faust-cchardet
     orjson
     pynacl
+    setuptools # for pkg_resources, remove with next release
   ];
 
   # upstream has no tests
