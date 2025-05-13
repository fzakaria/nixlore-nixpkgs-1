From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python312Packages.pysptk: unbreak on Darwin
Date: Tue, 13 May 2025 07:28:42 +0000
Message-ID: <406692.patch.59ac94d35925@nixpkgs.nixlore.dev>
In-Reply-To: <406692@nixpkgs.nixlore.dev>
References: <406692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406692/commits/59ac94d35925b86f84439887fc87ee2d36a42f62
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add setuptools as dependency to fix pkg_resources import error.
---
 pkgs/development/python-modules/pysptk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
index e148d8af8b06..1e070413f8f0 100644
--- a/pkgs/development/python-modules/pysptk/default.nix
+++ b/pkgs/development/python-modules/pysptk/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   cython,
   decorator,
@@ -8,6 +7,7 @@
   numpy,
   pythonOlder,
   scipy,
+  setuptools,
   six,
 }:
 
@@ -31,6 +31,7 @@ buildPythonPackage rec {
     decorator
     numpy
     scipy
+    setuptools
     six
   ];
 
@@ -40,7 +41,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pysptk" ];
 
   meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Wrapper for Speech Signal Processing Toolkit (SPTK)";
     homepage = "https://pysptk.readthedocs.io/";
     license = licenses.mit;
