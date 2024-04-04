From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.apycula: refactor
Date: Thu, 04 Apr 2024 17:00:31 +0000
Message-ID: <301596.patch.c75749aa472a@nixpkgs.nixlore.dev>
In-Reply-To: <301596@nixpkgs.nixlore.dev>
References: <301596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301596/commits/c75749aa472a728bc039a6e3448ac74ed2cad2a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apycula/default.nix        | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
index b034a5166a72..98343067bf85 100644
--- a/pkgs/development/python-modules/apycula/default.nix
+++ b/pkgs/development/python-modules/apycula/default.nix
@@ -1,19 +1,20 @@
 { lib
 , buildPythonPackage
-, pythonOlder
+, crc
+, crcmod
 , fetchPypi
-, setuptools-scm
 , numpy
+, openpyxl
 , pandas
 , pillow
-, crcmod
-, openpyxl
+, pythonOlder
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "apycula";
   version = "0.12";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -23,16 +24,17 @@ buildPythonPackage rec {
     hash = "sha256-aF/JVm4d6c631y+RdsCk3pAVSroRBY+lW2wBRvgcQH8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    crc
+    crcmod
     numpy
+    openpyxl
     pandas
     pillow
-    crcmod
-    openpyxl
   ];
 
   # tests require a physical FPGA
