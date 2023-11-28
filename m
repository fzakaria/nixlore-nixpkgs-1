From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.starline: 0.1.5 -> 0.2.0"
Date: Tue, 28 Nov 2023 16:26:22 +0000
Message-ID: <270690.patch.e02aed04efe5@nixpkgs.nixlore.dev>
In-Reply-To: <270690@nixpkgs.nixlore.dev>
References: <270690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270690/commits/e02aed04efe5810d3a6d2730a9e05f7a8b8def79
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 437c6150971ff08e0f4b26021e28c1edfafde571 because
version 0.2.0 was yanked from PyPI.
See https://github.com/Anonym-tsk/starline/issues/4.
---
 pkgs/development/python-modules/starline/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starline/default.nix b/pkgs/development/python-modules/starline/default.nix
index ce7418a88734..4f4ad545f2df 100644
--- a/pkgs/development/python-modules/starline/default.nix
+++ b/pkgs/development/python-modules/starline/default.nix
@@ -2,21 +2,23 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, aiohttp
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "starline";
-  version = "0.2.0";
+  version = "0.1.5";
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "550b00ab95cf59d933f7708abab40a4e41e5790e62b653471afe86a3af3320e6";
+    sha256 = "1753f5fcd2a6976aed775afb03f8392159f040c673917cc0c634510d95c13cb9";
   };
 
   propagatedBuildInputs = [
+    aiohttp
     requests
   ];
 
