From: "Leonardo Romor" <leonardo.romor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexpnr: added default latest prjxray db as dependency
Date: Mon, 06 Jan 2025 23:52:47 +0000
Message-ID: <371609.patch.43239ff7667b@nixpkgs.nixlore.dev>
In-Reply-To: <371609@nixpkgs.nixlore.dev>
References: <371609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371609/commits/43239ff7667bbc396b4973bceef328e5b304ec8e
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextpnr/package.nix | 36 ++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 86117c35fa38..f5b7bb2e09cd 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   cmake,
   boost,
+  pypy3,
   python3,
   eigen,
   python3Packages,
@@ -16,6 +17,15 @@
   wrapQtAppsHook ? null,
   qtbase ? null,
   OpenGL ? null,
+  # PyPy yields large improvements in build time and runtime performance, and
+  # IceStorm isn't intended to be used as a library other than by the nextpnr
+  # build process (which is also sped up by using PyPy), so we use it by default.
+  # See 18839e1 for more details.
+  #
+  # FIXME(aseipp, 3/1/2021): pypy seems a bit busted since stdenv upgrade to gcc
+  # 10/binutils 2.34, so short-circuit this for now in passthru below (done so
+  # that downstream overrides can't re-enable pypy and break their build somehow)
+  usePyPy ? stdenv.hostPlatform.system == "x86_64-linux",
 }:
 
 let
@@ -27,12 +37,18 @@ let
   pname = "nextpnr";
   version = "0.7";
 
+  passthru = rec {
+    pythonPkg = if (false && usePyPy) then pypy3 else python3;
+    pythonInterp = pythonPkg.interpreter;
+  };
+
   main_src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "nextpnr";
     rev = "${pname}-${version}";
-    hash = "sha256-YIAQcCg9RjvCys1bQ3x+sTgTmnmEeXVbt9Lr6wtg1pA=";
+    hash = "sha256-lSY9Zn2CzEyTMU3D0Hv2jnScEtdY5wOEwGTS+pjGcGk=";
     name = "nextpnr";
+    fetchSubmodules = true;
   };
 
   test_src = fetchFromGitHub {
@@ -42,6 +58,14 @@ let
     hash = "sha256-83suMftMtnaRFq3T2/I7Uahb11WZlXhwYt6Q/rqi2Yo=";
     name = "nextpnr-tests";
   };
+
+  prjxray = fetchFromGitHub {
+    owner = "f4pga";
+    repo = "prjxray-db";
+    rev = "0a0addedd73e7e4139d52a6d8db4258763e0f1f3";
+    hash = "sha256-cU30ZtT+Olkcxzf/vopCT2d4IBG5vU9K3hHIvvy466c=";
+    name = "prjxray-db";
+  };
 in
 
 stdenv.mkDerivation rec {
@@ -68,6 +92,7 @@ stdenv.mkDerivation rec {
   ] ++ (lib.optional enableGui wrapQtAppsHook);
   buildInputs =
     [
+      passthru.pythonPkg
       boostPython
       eigen
       python3Packages.apycula
@@ -75,6 +100,8 @@ stdenv.mkDerivation rec {
     ++ (lib.optional enableGui qtbase)
     ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
 
+  hash = "sha256-M6LMaqPli71YvJS/4iwvowCyVaf+qe8WSICR3CgdU34=";
+
   cmakeFlags =
     let
       # the specified version must always start with "nextpnr-", so add it if
@@ -94,16 +121,23 @@ stdenv.mkDerivation rec {
       # warning: high RAM usage
       "-DSERIALIZE_CHIPDBS=OFF"
       "-DHIMBAECHEL_GOWIN_DEVICES=all"
+
+      # prjxray
+      "-DHIMBAECHEL_XILINX_DEVICES=xc7a50t;xc7a100t;xc7a200t"
+      "-DHIMBAECHEL_PRJXRAY_DB=${prjxray}"
     ]
     ++ (lib.optional enableGui "-DBUILD_GUI=ON")
     ++ (lib.optional (
       enableGui && stdenv.hostPlatform.isDarwin
     ) "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks");
 
+
   postPatch = ''
     # use PyPy for icestorm if enabled
     substituteInPlace ./ice40/CMakeLists.txt \
       --replace ''\'''${PYTHON_EXECUTABLE}' '${icestorm.pythonInterp}'
+    substituteInPlace ./himbaechel/uarch/xilinx/CMakeLists.txt \
+      --replace 'pypy3' ${passthru.pythonInterp}
   '';
 
   preBuild = ''
