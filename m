From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.camelot: 0.11.0 -> 1.0.9
Date: Thu, 20 Mar 2025 21:30:28 +0000
Message-ID: <391671.patch.eb40571b808a@nixpkgs.nixlore.dev>
In-Reply-To: <391671@nixpkgs.nixlore.dev>
References: <391671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391671/commits/eb40571b808a9f1dfe7002fd7cf126fc86afa070
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/camelot/default.nix         | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
index 5681d20453c8..be72b9b1488e 100644
--- a/pkgs/development/python-modules/camelot/default.nix
+++ b/pkgs/development/python-modules/camelot/default.nix
@@ -5,35 +5,37 @@
   click,
   fetchPypi,
   lib,
-  opencv4,
+  opencv-python-headless,
   openpyxl,
   pandas,
   pdfminer-six,
+  pillow,
   pkgs,
   pypdf,
+  pypdfium2,
   setuptools,
   tabulate,
 }:
 
 buildPythonPackage rec {
   pname = "camelot-py";
-  version = "0.11.0";
+  version = "1.0.9";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-l6fZBtaF5AWaSlSaY646UfCrcqPIJlV/hEPGWhGB3+Y=";
+    pname = "camelot_py";
+    inherit version;
+    hash = "sha256-1D2Idm98NGKAP/EUZOfT0VqSI+hFly3ith73w/YtMgA=";
   };
 
   patches = [ ./ghostscript.patch ];
 
   postPatch = ''
     substituteInPlace camelot/backends/ghostscript_backend.py \
-      --replace-fail 'find_library("gs")' '""' \
       --replace-fail '@ghostscript@' ${lib.getExe pkgs.ghostscript_headless}
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  pythonRelaxDeps = [ "pypdf" ];
 
   build-system = [ setuptools ];
 
@@ -41,11 +43,13 @@ buildPythonPackage rec {
     chardet
     charset-normalizer
     click
-    opencv4
+    opencv-python-headless
     openpyxl
     pandas
     pdfminer-six
+    pillow
     pypdf
+    pypdfium2
     tabulate
   ];
 
