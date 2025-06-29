From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ase: 3.25.0 -> 3.25.0-unstable-2025-06-24
Date: Sun, 29 Jun 2025 04:38:45 +0000
Message-ID: <420916.patch.6797d8a8d186@nixpkgs.nixlore.dev>
In-Reply-To: <420916@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916/commits/6797d8a8d186c9e655f988033a1a3857661c935b
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ase/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
index a512bc2ae135..09d2b92ffe7f 100644
--- a/pkgs/development/python-modules/ase/default.nix
+++ b/pkgs/development/python-modules/ase/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchFromGitLab,
   buildPythonPackage,
   isPy27,
   fetchPypi,
@@ -28,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "ase";
-  version = "3.25.0";
+  version = "3.25.0-unstable-2025-06-24";
   pyproject = true;
 
-  disabled = isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-N0z4yp/liPBdboVto8nBfvJi3JaAJ7Ix1EkzQUDJYsI=";
+  src = fetchFromGitLab {
+    owner = "ase";
+    repo = "ase";
+    rev = "4e22dabfbe7ae2329e50260ca1b6f08a83527ac3";
+    hash = "sha256-ehMyVtPxfTxT8T418VyLGnUEyYip4LPTTaGL0va7qgM=";
   };
 
   build-system = [ setuptools ];
@@ -62,10 +63,6 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # AssertionError: assert (1 != 0) == False
-    # TypeError: list indices must be integers or slices, not numpy.bool
-    "test_long"
-
     "test_fundamental_params"
     "test_ase_bandstructure"
     "test_imports"
