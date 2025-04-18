From: "Rehno Lindeque" <rehno.lindeque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deep-chainmap: fix 0.1.2 build system change to hatchling
Date: Fri, 18 Apr 2025 15:32:07 +0000
Message-ID: <399773.patch.c55a2c661043@nixpkgs.nixlore.dev>
In-Reply-To: <399773@nixpkgs.nixlore.dev>
References: <399773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399773/commits/c55a2c6610435ffb0f833685536a72166c4db90f
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-chainmap/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deep-chainmap/default.nix b/pkgs/development/python-modules/deep-chainmap/default.nix
index f682de99cbad..9b3c6c9ac240 100644
--- a/pkgs/development/python-modules/deep-chainmap/default.nix
+++ b/pkgs/development/python-modules/deep-chainmap/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "deep-chainmap";
   version = "0.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "deep_chainmap";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-R7Pfh+1bYJ7LCU+0SyZi2XGOsgL1zWiMkp1z9HD1I1w=";
   };
 
+  build-system = [ hatchling ];
+
   # Tests are not published to pypi
   doCheck = false;
 
@@ -23,7 +26,7 @@ buildPythonPackage rec {
   # See the guide for more information: https://nixos.org/nixpkgs/manual/#chap-meta
   meta = with lib; {
     description = "Recursive subclass of ChainMap";
-    homepage = "https://github.com/neutrinoceros/deep-chainmap";
+    homepage = "https://github.com/neutrinoceros/deep_chainmap";
     license = licenses.mit;
     maintainers = with maintainers; [ rehno-lindeque ];
   };
