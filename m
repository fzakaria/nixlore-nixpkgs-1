From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomboy-ng: 0.40 -> 0.41
Date: Fri, 06 Dec 2024 21:42:18 +0000
Message-ID: <362578.patch.d60dda817b72@nixpkgs.nixlore.dev>
In-Reply-To: <362578@nixpkgs.nixlore.dev>
References: <362578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362578/commits/d60dda817b724e4fb25cf6b24aefb32950543cdb
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomboy-ng/package.nix         |  4 +--
 .../to/tomboy-ng/simplify-build-script.patch  | 28 ++++++++-----------
 2 files changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
index 4341d4ac8325..83edbf65cfa5 100644
--- a/pkgs/by-name/to/tomboy-ng/package.nix
+++ b/pkgs/by-name/to/tomboy-ng/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomboy-ng";
-  version = "0.40";
+  version = "0.41";
 
   src = fetchFromGitHub {
     owner = "tomboy-notes";
     repo = "tomboy-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QRv0LVZpRxW9c/cCcDsMSAYQ3zuYa39VJbcys5N+1x0=";
+    hash = "sha256-W5pW2QwAFKhs8O5TqUbe2i+uMGDU1G4wZ+f+rfn9+ds=";
   };
   kcontrols = fetchFromGitHub {
     owner = "davidbannon";
diff --git a/pkgs/by-name/to/tomboy-ng/simplify-build-script.patch b/pkgs/by-name/to/tomboy-ng/simplify-build-script.patch
index d2b08ca2a080..9fce6305945a 100644
--- a/pkgs/by-name/to/tomboy-ng/simplify-build-script.patch
+++ b/pkgs/by-name/to/tomboy-ng/simplify-build-script.patch
@@ -1,17 +1,17 @@
 diff --git a/buildit.bash b/buildit.bash
-index 6606562..57b9e14 100755
+index 47e861b..ce52387 100755
 --- a/buildit.bash
 +++ b/buildit.bash
-@@ -61,7 +61,7 @@ EXCLUDEMESSAGE=" -vm6058,2005,5027 "	# cut down on compiler noise
+@@ -63,7 +63,7 @@ EXCLUDEMESSAGE=" -vm6058,2005,5027 "	# cut down on compiler noise
  # 6058 - note about things not being inlined
  # 5027 - var not used
  # 2005 - level 2 comment
--FPCHARD=" -Cg  -k-pie -k-znow "
-+FPCHARD=""
- AUTODOWNLOAD=FALSE			# downloading large file, use -d to allow it
+-FPCHARD=" -Cg  -k-pie -k-znow "   # might get cancelled with a NOHARDENING semaphore file.
++FPCHARD=""   # might get cancelled with a NOHARDENING semaphore file.
+ AUTODOWNLOAD=FALSE			      # downloading large file, use -d to allow it
  
  # ------------------------ Some functions ------------------------
-@@ -180,8 +180,6 @@ if [ "$CPU" = "powerpc64le" ]; then	# power does not like intel switches !
+@@ -196,8 +196,6 @@ if [ "$CPU" = "powerpc64le" ]; then	   # power does not like intel switches !
  fi
  
  TARGET="$CPU-$OS"
@@ -20,7 +20,7 @@ index 6606562..57b9e14 100755
  CheckForQt5
  
  # OK, if to here, we have a fpc and lazbuild, but which FPC ?
-@@ -228,8 +226,8 @@ cd "$K_DIR"		# WARNING, kcontrols is not part of the github zip file, its added
+@@ -244,8 +242,8 @@ cd "$K_DIR"		# WARNING, kcontrols is not part of the github zip file, its added
  
  # Here we build just the kmemo.pas part of kcontrols.
  
@@ -31,7 +31,7 @@ index 6606562..57b9e14 100755
  
  FPCKOPT=" -B -MObjFPC -Scgi -Cg -O1 -g -gl -l -vewnibq -vh- $EXCLUDEMESSAGES -Fi$K_DIR"
  FPCKUNITS=" -Fu$LAZ_DIR/packager/units/$TARGET -Fu$LAZ_DIR/components/lazutils/lib/$TARGET"
-@@ -237,7 +235,7 @@ FPCKUNITS="$FPCKUNITS -Fu$LAZ_DIR/components/buildintf/units/$TARGET -Fu$LAZ_DIR
+@@ -253,7 +251,7 @@ FPCKUNITS="$FPCKUNITS -Fu$LAZ_DIR/components/buildintf/units/$TARGET -Fu$LAZ_DIR
  FPCKUNITS="$FPCKUNITS -Fu$LAZ_DIR/lib/$TARGET -Fu$LAZ_DIR/lcl/units/$TARGET -Fu$LAZ_DIR/lcl/units/$TARGET/$WIDGET"
  FPCKUNITS="$FPCKUNITS -Fu$LAZ_DIR/components/cairocanvas/lib/$TARGET/$WIDGET -Fu$LAZ_DIR/components/lazcontrols/lib/$TARGET/$WIDGET"
  FPCKUNITS="$FPCKUNITS -Fu$LAZ_DIR/components/ideintf/units/$TARGET/$WIDGET -Fu$LAZ_DIR/components/printers/lib/$TARGET/$WIDGET"
@@ -40,7 +40,7 @@ index 6606562..57b9e14 100755
  
  RUNIT="$COMPILER $EXCLUDEMESSAGE $FPCKOPT  $FPCHARD $LAZUNITSRC  $FPCKUNITS kmemo.pas"
  
-@@ -245,12 +243,12 @@ echo "--------------- kcontrols COMPILE COMMAND -------------"
+@@ -261,12 +259,12 @@ echo "--------------- kcontrols COMPILE COMMAND -------------"
  echo "$RUNIT"
  echo "-----------------"
  
@@ -55,7 +55,7 @@ index 6606562..57b9e14 100755
  	echo "ERROR failed to build KControls, exiting..."
  	K_DIR=""
  	exit 1
-@@ -301,7 +299,7 @@ UNITS="$UNITS -Fu$LAZ_DIR/lcl/units/$TARGET"
+@@ -318,7 +316,7 @@ UNITS="$UNITS -Fu$LAZ_DIR/lcl/units/$TARGET"
  UNITS="$UNITS -Fu$LAZ_DIR/packager/units/$TARGET"
  
  UNITS="$UNITS -Fu$SOURCE_DIR/"
@@ -64,7 +64,7 @@ index 6606562..57b9e14 100755
  
  OPT2=" -dLCL -dLCL$WIDGET" 
  DEFS="-dDisableLCLGIF -dDisableLCLJPEG -dDisableLCLPNM -dDisableLCLTIFF"
-@@ -322,11 +320,10 @@ RUNIT="$COMPILER $OPT1 $FPCHARD $UNITS $LAZUNITSRC $OPT2 $DEFS $PROJ.lpr"
+@@ -339,7 +337,7 @@ RUNIT="$COMPILER $OPT1 $FPCHARD $UNITS $LAZUNITSRC $OPT2 $DEFS $PROJ.lpr"
  echo "------------ tomboy-ng COMPILE COMMAND --------------------"
  echo "$RUNIT" 
  
@@ -72,8 +72,4 @@ index 6606562..57b9e14 100755
 +TOMBOY_NG_VER="$VERSION" $RUNIT
  
  if [ ! -e "$PROJ" ]; then
-     echo "======================== ERROR, COMPILE FAILED source/tomboy-ng.log ====="
--    cat tomboy-ng.log
-     echo "=========================================================== END of LOG =="
-     exit 1
- else
+     echo "======== ERROR, COMPILE FAILED see source/tomboy-ng.log ====="
