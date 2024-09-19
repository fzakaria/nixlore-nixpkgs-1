From: =?utf-8?q?J=C3=A9r=C3=A9my_Garniaux?= <jeremy.garniaux@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add mapperfr
Date: Thu, 19 Sep 2024 19:50:29 +0000
Message-ID: <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
In-Reply-To: <343101@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101/commits/4096bedc1098ce4abe9a3f1db765612f7689e77f
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/earcut/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
index 4c37303a63ca..ee9bf98e2b9b 100644
--- a/pkgs/development/python-modules/earcut/default.nix
+++ b/pkgs/development/python-modules/earcut/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   numpy,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   buildPythonPackage,
 }:
@@ -10,9 +10,11 @@ buildPythonPackage rec {
   pname = "earcut";
   version = "1.1.5";
   pyproject = true;
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IcVbAy/guQZY5/MF4e5AjLT3Z4LFBm2GJzrftLbMI+A=";
+  src = fetchFromGitHub {
+    owner = "vojtatom";
+    repo = "earcut.py";
+    rev = "d8405873117a79b4c01128fed5cb7af3f3faa0a0";
+    hash = "sha256-aRNY8I7hh7MMrGTQ7uIkeN2WNqezY2sSryZnATai7Vg=";
   };
 
   build-system = [
@@ -25,8 +27,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "earcut" ];
 
-  meta = with lib; {
-    description = "A pure Python port of the earcut JS triangulation library";
+  meta = {
+    description = "Pure Python port of the earcut JS triangulation library";
     homepage = "https://pypi.org/project/earcut/";
     license = licenses.isc;
     maintainers = with maintainers; teams.geospatial.members ++ [ mapperfr ];
