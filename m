From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev27
Date: Tue, 03 Nov 2026 12:06:43 +0000
Message-ID: <582660.patch.92111190146d@nixpkgs.nixlore.dev>
In-Reply-To: <582660@nixpkgs.nixlore.dev>
References: <582660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582660/commits/92111190146d063d878fdcad7d1bf68be6a0efc9
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we include the optional `pindakaas` dependency by default to maintain
feature parity with the old version that depended on `pypblib` for PB
encodings
---
 .../development/python-modules/python-sat/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index f1aeef43c62c..f4933dc0cc1e 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -4,9 +4,10 @@
   lib,
   setuptools,
   six,
-  pypblib,
   pytestCheckHook,
   fetchurl,
+  withPbEncodings ? true,
+  pindakaas,
 }:
 let
   kissat404src = fetchurl {
@@ -20,7 +21,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "python-sat";
-  version = "1.9.dev15";
+  version = "1.9.dev27";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -28,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "python_sat";
-    hash = "sha256-WipYAiJIziz5OVtWBoUYXkdzxFKinrCuhmLWdhEzbNM=";
+    hash = "sha256-1iECb5/tCP8cF1gXLTxMAb+9R9tbm58fcnOXZani/ko=";
   };
 
   # The kissat source archive is not included in the repo and pysat attempts to
@@ -44,8 +45,8 @@ buildPythonPackage (finalAttrs: {
 
   propagatedBuildInputs = [
     six
-    pypblib
-  ];
+  ]
+  ++ lib.optional withPbEncodings pindakaas;
 
   pythonImportsCheck = [
     "pysat"
