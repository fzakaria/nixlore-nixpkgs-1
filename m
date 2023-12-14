From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] screeninfo: fix darwin support
Date: Thu, 14 Dec 2023 04:30:26 +0000
Message-ID: <274139.patch.20a586cefccb@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/20a586cefccb291b5a616186a012c049b8e34ca1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/screeninfo/default.nix     | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
index 40479baca0d1..dfcf653bcbdd 100644
--- a/pkgs/development/python-modules/screeninfo/default.nix
+++ b/pkgs/development/python-modules/screeninfo/default.nix
@@ -1,14 +1,5 @@
-{ stdenv
-, lib
-, buildPythonPackage
-, fetchFromGitHub
-, libX11
-, libXinerama
-, libXrandr
-, poetry-core
-, pytestCheckHook
-, pythonOlder
-}:
+{ stdenv, lib, buildPythonPackage, fetchFromGitHub, libX11, libXinerama
+, libXrandr, poetry-core, pytestCheckHook, pythonOlder, fetchpatch }:
 
 buildPythonPackage rec {
   pname = "screeninfo";
@@ -24,8 +15,24 @@ buildPythonPackage rec {
     hash = "sha256-TEy4wff0eRRkX98yK9054d33Tm6G6qWrd9Iv+ITcFmA=";
   };
 
-  nativeBuildInputs = [
-    poetry-core
+  nativeBuildInputs = [ poetry-core ];
+
+  patches = lib.optionals stdenv.isDarwin [
+    (fetchpatch {
+      url =
+        "https://github.com/rr-/screeninfo/commit/26647c49000397236c0fbd023e90a6de80233d3a.patch";
+      hash = "sha256-wTZK1H7qKujfzFT4SMGOGUpo5ueC+sHbMPQIDQ6X4C0=";
+    })
+    (fetchpatch {
+      url =
+        "https://github.com/rr-/screeninfo/commit/14de5bcae417fb85e3071bdaf2e7d2448a246a12.patch";
+      hash = "sha256-7VRn7uzU9InwKzpYl99KHDV8hqyEeG69fwzdBgVrGH8=";
+    })
+    (fetchpatch {
+      url =
+        "https://github.com/rr-/screeninfo/commit/7de22e3fc4662586e13e87fbd65684efe0cca05e.patch";
+      hash = "sha256-InbqJwAxP1TpAxlKx1cdumA5ozO6HHo5jNTb5tx78K8=";
+    })
   ];
 
   postPatch = ''
@@ -37,9 +44,7 @@ buildPythonPackage rec {
       --replace 'load_library("Xrandr")' 'ctypes.cdll.LoadLibrary("${libXrandr}/lib/libXrandr.so")'
   '';
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
     # We don't have a screen
@@ -49,10 +54,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "screeninfo" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Fetch location and size of physical screens";
     homepage = "https://github.com/rr-/screeninfo";
     license = licenses.mit;
-    maintainers = with maintainers; [ nickhu ];
+    maintainers = with maintainers; [ nickhu techknowlogick ];
   };
 }
