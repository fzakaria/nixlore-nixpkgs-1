From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyzbar: use minimal zbar library
Date: Fri, 07 Feb 2025 17:54:52 +0000
Message-ID: <380152.patch.8b14bd43791b@nixpkgs.nixlore.dev>
In-Reply-To: <380152@nixpkgs.nixlore.dev>
References: <380152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380152/commits/8b14bd43791b37367d3a44d2b6e0d2fa8daaba3d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzbar/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index df3157915943..8bfd6f404bc5 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -10,6 +10,12 @@
   setuptools,
 }:
 
+let
+  zbar' = zbar.override {
+    enableVideo = false;
+    withXorg = false;
+  };
+in
 buildPythonPackage rec {
   pname = "pyzbar";
   version = "0.1.9";
@@ -24,7 +30,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  buildInputs = [ zbar ];
+  buildInputs = [ zbar' ];
 
   dependencies = [
     pillow
@@ -39,7 +45,7 @@ buildPythonPackage rec {
     substituteInPlace pyzbar/zbar_library.py \
       --replace-fail \
         "find_library('zbar')" \
-        '"${lib.getLib zbar}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}"'
+        '"${lib.getLib zbar'}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
   disabledTests = [
