From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.apycula: clean-up requirements
Date: Thu, 04 Apr 2024 17:00:32 +0000
Message-ID: <301596.patch.309cf7f3e447@nixpkgs.nixlore.dev>
In-Reply-To: <301596@nixpkgs.nixlore.dev>
References: <301596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301596/commits/309cf7f3e44723d6f65355579fbe10c82202fe8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apycula/default.nix        | 33 ++++++-------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
index 98343067bf85..c41dd8fea278 100644
--- a/pkgs/development/python-modules/apycula/default.nix
+++ b/pkgs/development/python-modules/apycula/default.nix
@@ -1,14 +1,10 @@
-{ lib
-, buildPythonPackage
-, crc
-, crcmod
-, fetchPypi
-, numpy
-, openpyxl
-, pandas
-, pillow
-, pythonOlder
-, setuptools-scm
+{
+  lib,
+  buildPythonPackage,
+  crc,
+  fetchPypi,
+  pythonOlder,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
@@ -24,25 +20,16 @@ buildPythonPackage rec {
     hash = "sha256-aF/JVm4d6c631y+RdsCk3pAVSroRBY+lW2wBRvgcQH8=";
   };
 
-  build-system = [
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
   dependencies = [
     crc
-    crcmod
-    numpy
-    openpyxl
-    pandas
-    pillow
   ];
 
-  # tests require a physical FPGA
+  # Tests require a physical FPGA
   doCheck = false;
 
-  pythonImportsCheck = [
-    "apycula"
-  ];
+  pythonImportsCheck = [ "apycula" ];
 
   meta = with lib; {
     description = "Open Source tools for Gowin FPGAs";
