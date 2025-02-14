From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boxx: fix build
Date: Fri, 14 Feb 2025 13:59:22 +0000
Message-ID: <382056.patch.9d6fdd0c1795@nixpkgs.nixlore.dev>
In-Reply-To: <382056@nixpkgs.nixlore.dev>
References: <382056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382056/commits/9d6fdd0c179540f268952ba59eaa4f5cd229b84b
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fn dependency is no longer required
- run tests only on Linux because xvfb is not available on other platforms
---
 pkgs/development/python-modules/boxx/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boxx/default.nix b/pkgs/development/python-modules/boxx/default.nix
index 1a0821f7d5fb..2a3cba0cda64 100644
--- a/pkgs/development/python-modules/boxx/default.nix
+++ b/pkgs/development/python-modules/boxx/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   python,
@@ -10,7 +11,6 @@
   pandas,
   imageio,
   snakeviz,
-  fn,
   pyopengl,
   seaborn,
   torch,
@@ -37,7 +37,6 @@ buildPythonPackage rec {
     pandas
     imageio
     snakeviz
-    fn
     pyopengl
     seaborn
   ];
@@ -50,6 +49,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "boxx" ];
 
+  doCheck = stdenv.hostPlatform.isLinux;
+
   checkPhase = ''
     xvfb-run ${python.interpreter} -m unittest
   '';
