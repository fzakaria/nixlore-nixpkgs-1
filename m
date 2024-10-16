From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_displaycal:_3.9.12_=E2=86=92_3.9.14?=
Date: Wed, 16 Oct 2024 08:05:27 +0000
Message-ID: <348976.patch.393388db3261@nixpkgs.nixlore.dev>
In-Reply-To: <348976@nixpkgs.nixlore.dev>
References: <348976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348976/commits/393388db3261bdf68d46f4155eaa6ab3e3c037b6
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/displaycal/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index 663668f9bfa3..e8a7f90ad9a1 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -1,5 +1,5 @@
 { lib
-, python311
+, python3
 , fetchPypi
 , wrapGAppsHook3
 , gtk3
@@ -8,16 +8,15 @@
 , argyllcms
 }:
 
-# wxPython-4.2.1 requires python < 3.12
-python311.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "displaycal";
-  version = "3.9.12";
+  version = "3.9.14";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "DisplayCAL";
     inherit version;
-    hash = "sha256-0NZ+fr3ilnyWE6+Xa8xqpccNe7WVvvQfQEYvdQ8rf/Q=";
+    hash = "sha256-2I5fiWgS9n7IY/ZayWBvEaP0uNIAXfvkyqQe2vLFPJw=";
   };
 
   nativeBuildInputs = [
@@ -25,7 +24,7 @@ python311.pkgs.buildPythonApplication rec {
     gtk3
   ];
 
-  propagatedBuildInputs = with python311.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; [
     build
     certifi
     wxpython
