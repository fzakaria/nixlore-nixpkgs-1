From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.biopython: refactor
Date: Thu, 09 May 2024 19:15:15 +0000
Message-ID: <310411.patch.e2fab2bf9c5a@nixpkgs.nixlore.dev>
In-Reply-To: <310411@nixpkgs.nixlore.dev>
References: <310411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310411/commits/e2fab2bf9c5a8e7446699280de967934961aab22
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/biopython/default.nix      | 24 ++++++++-----------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index 2baa052011d5..051f66845dec 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, setuptools
-, numpy
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  numpy,
 }:
 
 buildPythonPackage rec {
@@ -24,16 +25,11 @@ buildPythonPackage rec {
     ./close_parser_on_time.patch
   ];
 
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
-  pythonImportsCheck = [
-    "Bio"
-  ];
+  pythonImportsCheck = [ "Bio" ];
 
   checkPhase = ''
     runHook preCheck
