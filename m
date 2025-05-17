From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.roadlib: add missing inputs
Date: Sat, 17 May 2025 22:20:15 +0000
Message-ID: <408170.patch.d1a06ea3d8d6@nixpkgs.nixlore.dev>
In-Reply-To: <408170@nixpkgs.nixlore.dev>
References: <408170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408170/commits/d1a06ea3d8d6c28d7bb6263156584229d3d93b8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5b0cecfd2bc72fd66c18dcf35ae76a84a007b8a)
---
 pkgs/development/python-modules/roadlib/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/roadlib/default.nix b/pkgs/development/python-modules/roadlib/default.nix
index 339db694ce2d..443c189bd707 100644
--- a/pkgs/development/python-modules/roadlib/default.nix
+++ b/pkgs/development/python-modules/roadlib/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
-  adal,
+  aiohttp,
+  cryptography,
   buildPythonPackage,
   fetchPypi,
   pyjwt,
   pythonOlder,
   setuptools,
+  requests,
   sqlalchemy,
 }:
 
@@ -24,11 +26,16 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    adal
+    cryptography
     pyjwt
+    requests
     sqlalchemy
   ];
 
+  optional-dependencies = {
+    async = [ aiohttp ];
+  };
+
   # Module has no test
   doCheck = false;
 
