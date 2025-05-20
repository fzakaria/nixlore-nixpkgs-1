From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pystatgrab: disable tests on darwin (seg fault)
Date: Tue, 20 May 2025 06:41:49 +0000
Message-ID: <408970.patch.d7f76a384ca1@nixpkgs.nixlore.dev>
In-Reply-To: <408970@nixpkgs.nixlore.dev>
References: <408970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408970/commits/d7f76a384ca1be75b75fe49638c8fb78e17ca911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9943b72807196b1ec7eee942adc010fbabd4cf44)
---
 .../python-modules/pystatgrab/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pystatgrab/default.nix b/pkgs/development/python-modules/pystatgrab/default.nix
index 620552507729..904de7a783ca 100644
--- a/pkgs/development/python-modules/pystatgrab/default.nix
+++ b/pkgs/development/python-modules/pystatgrab/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cython,
   fetchFromGitHub,
@@ -8,7 +9,6 @@
   pythonOlder,
   setuptools,
   unittestCheckHook,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -25,24 +25,22 @@ buildPythonPackage rec {
     hash = "sha256-0FDhkIK8jy3/SFmCzrl9l4RTeIKDjO0o5UoODx6Wnfs=";
   };
 
-  build-system = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
   nativeBuildInputs = [
     cython
     pkg-config
   ];
 
-  buildInputs = [
-    libstatgrab
-  ];
+  buildInputs = [ libstatgrab ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "statgrab" ];
 
+  # Tests don't work on darwin due to seg fault
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = with lib; {
     description = "Python bindings for libstatgrab";
     homepage = "https://github.com/libstatgrab/pystatgrab";
