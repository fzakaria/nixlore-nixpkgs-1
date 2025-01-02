From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] boost: Split python module into separate derivation
Date: Thu, 02 Jan 2025 14:25:36 +0000
Message-ID: <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
In-Reply-To: <370251@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251/commits/564ca09a27980fbdc0247d259bf536147dc0f62e
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/gplates/default.nix          |  11 +-
 pkgs/by-name/an/antimony/package.nix          |   2 +-
 pkgs/by-name/ba/banana-vera/package.nix       |   2 +-
 pkgs/by-name/co/coal/package.nix              |   8 +-
 pkgs/by-name/fr/freecad/package.nix           |   2 +-
 pkgs/by-name/fr/freeorion/package.nix         |   5 +-
 pkgs/by-name/ge/geant4/package.nix            |  12 +-
 .../ge/gepetto-viewer-corba/package.nix       |   4 +-
 pkgs/by-name/ge/gepetto-viewer/package.nix    |   3 +-
 pkgs/by-name/gl/glom/package.nix              |  11 +-
 pkgs/by-name/le/ledger/package.nix            |  17 +--
 .../li/libtorrent-rasterbar-1_2_x/package.nix |  22 +--
 .../li/libtorrent-rasterbar-2_0_x/package.nix |  20 +--
 pkgs/by-name/ne/nextpnr/package.nix           |  12 +-
 pkgs/by-name/pi/pinocchio/package.nix         |   8 +-
 pkgs/by-name/yo/yosys/package.nix             |   7 +-
 pkgs/development/libraries/boost/generic.nix  |  73 ++++-----
 pkgs/development/libraries/boost/python.nix   | 143 ++++++++++++++++++
 .../libraries/valhalla/default.nix            |   2 +-
 .../python-modules/eigenpy/default.nix        |   4 +-
 .../python-modules/gattlib/default.nix        |   4 +-
 .../python-modules/gfal2-python/default.nix   |   4 +-
 .../python-modules/graph-tool/default.nix     |   8 +-
 .../python-modules/medpy/default.nix          |   4 +-
 .../python-modules/metawear/default.nix       |   4 +-
 .../python-modules/opencamlib/default.nix     |   4 +-
 .../python-modules/openusd/default.nix        |   4 +-
 .../python-modules/py3exiv2/default.nix       |   4 +-
 .../python-modules/pybind11/default.nix       |   4 +-
 .../python-modules/pycuda/default.nix         |   6 +-
 .../python-modules/pyftgl/default.nix         |   4 +-
 .../python-modules/python-mapnik/default.nix  |  35 +++--
 .../python-modules/rdkit/default.nix          |   5 +-
 .../python-modules/vowpalwabbit/default.nix   |  27 +++-
 .../vowpalwabbit/fix-supplied-rapidjson.patch |  13 ++
 pkgs/kde/gear/kopeninghours/default.nix       |   5 +-
 pkgs/tools/filesystems/ceph/default.nix       |   7 +-
 pkgs/tools/misc/calamares/default.nix         |   2 +-
 pkgs/top-level/all-packages.nix               |  11 +-
 pkgs/top-level/python-packages.nix            |  28 +---
 40 files changed, 312 insertions(+), 239 deletions(-)
 create mode 100644 pkgs/development/libraries/boost/python.nix
 create mode 100644 pkgs/development/python-modules/vowpalwabbit/fix-supplied-rapidjson.patch

diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
index 2c49536d993d..2dc27cfc06b4 100644
--- a/pkgs/applications/science/misc/gplates/default.nix
+++ b/pkgs/applications/science/misc/gplates/default.nix
@@ -28,13 +28,6 @@ let
       numpy
     ]
   );
-  boost' = boost.override {
-    enablePython = true;
-    inherit python;
-  };
-  cgal' = cgal.override {
-    boost = boost';
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gplates";
@@ -63,8 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost'
-    cgal'
+    (boost.withPython python3)
+    cgal
     gdal
     glew
     gmp
diff --git a/pkgs/by-name/an/antimony/package.nix b/pkgs/by-name/an/antimony/package.nix
index 05c29ae9e698..0911dd288430 100644
--- a/pkgs/by-name/an/antimony/package.nix
+++ b/pkgs/by-name/an/antimony/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libpng
     python3
-    python3.pkgs.boost
+    python3.pkgs.boost-python
     libGLU
     libGL
     libsForQt5.qtbase
diff --git a/pkgs/by-name/ba/banana-vera/package.nix b/pkgs/by-name/ba/banana-vera/package.nix
index cfaa1713635e..cb977f63fde4 100644
--- a/pkgs/by-name/ba/banana-vera/package.nix
+++ b/pkgs/by-name/ba/banana-vera/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     python310
-    python310.pkgs.boost
+    python310.pkgs.boost-python
     tcl
   ];
 
diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
index c1024bb275c7..3762aac6d5db 100644
--- a/pkgs/by-name/co/coal/package.nix
+++ b/pkgs/by-name/co/coal/package.nix
@@ -41,17 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs =
     [
       assimp
+      boost
+      eigen
       jrl-cmakemodules
       octomap
       qhull
       zlib
     ]
-    ++ lib.optionals (!pythonSupport) [
-      boost
-      eigen
-    ]
     ++ lib.optionals pythonSupport [
-      python3Packages.boost
+      python3Packages.boost-python
       python3Packages.eigenpy
     ];
 
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 65ba69585468..c52ae76b717e 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -35,7 +35,7 @@
 }:
 let
   pythonDeps = with python3Packages; [
-    boost
+    boost-python
     gitpython # for addon manager
     ifcopenshell
     matplotlib
diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index dff37f9b7ea8..af0bf80a9a24 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -37,11 +37,8 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    (boost.override {
-      enablePython = true;
-      python = python3;
-    })
     (python3.withPackages (p: with p; [ pycodestyle ]))
+    (boost.withPython python3)
     SDL2
     freetype
     glew
diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index 8f0ad718f4e7..97b4b3f933a0 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   callPackage,
-  boost,
   clhep,
   cmake,
   coin3d,
@@ -26,17 +25,10 @@
   enableQt ? false,
   enableXM ? false,
   enableOpenGLX11 ? !stdenv.hostPlatform.isDarwin,
-  enablePython ? false,
+  enablePython ? true,
   enableRaytracerX11 ? false,
 }:
 
-let
-  boost_python = boost.override {
-    enablePython = true;
-    python = python3;
-  };
-in
-
 stdenv.mkDerivation rec {
   version = "11.3.2";
   pname = "geant4";
@@ -98,8 +90,8 @@ stdenv.mkDerivation rec {
       motif
     ]
     ++ lib.optionals enablePython [
-      boost_python
       python3
+      python3.pkgs.boost-python
     ];
 
   propagatedBuildInputs =
diff --git a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
index 403edf307934..c0a676e6ebda 100644
--- a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
@@ -1,10 +1,8 @@
 {
-  boost,
   cmake,
   doxygen,
   fetchFromGitHub,
   fontconfig,
-  gepetto-viewer,
   lib,
   pkg-config,
   python3Packages,
@@ -39,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    python3Packages.boost
+    python3Packages.boost-python
     python3Packages.gepetto-viewer
     python3Packages.omniorbpy
   ];
diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
index e9d494187ebd..6493e6c331d1 100644
--- a/pkgs/by-name/ge/gepetto-viewer/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer/package.nix
@@ -1,5 +1,4 @@
 {
-  boost,
   cmake,
   darwin,
   doxygen,
@@ -42,7 +41,7 @@ let
     ];
 
     buildInputs = [
-      python3Packages.boost
+      python3Packages.boost-python
       python3Packages.python-qt
       libsForQt5.qtbase
     ];
diff --git a/pkgs/by-name/gl/glom/package.nix b/pkgs/by-name/gl/glom/package.nix
index 3da677d706ba..407664b5f1d2 100644
--- a/pkgs/by-name/gl/glom/package.nix
+++ b/pkgs/by-name/gl/glom/package.nix
@@ -13,14 +13,12 @@
   graphviz,
   makeFontsConf,
   freefont_ttf,
-  boost,
   libxmlxx3,
   libxslt,
   libgdamm,
   libarchive,
   libepc,
   python311,
-  python3,
   ncurses,
   glibmm,
   gtk3,
@@ -66,8 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  python_boost = python311.withPackages (pkgs: with pkgs; [ pygobject3 ]);
-
   sphinx-build = python311.pkgs.sphinx.overrideAttrs (super: {
     postFixup =
       super.postFixup or ""
@@ -77,11 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
       '';
   });
 
-  boost_python = boost.override {
-    enablePython = true;
-    python = finalAttrs.python_boost;
-  };
-
   nativeBuildInputs = [
     pkg-config
     autoconf
@@ -101,12 +92,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    finalAttrs.boost_python
     glibmm
     gtk3
     openssl
     libxmlxx3
     libxslt
+    python311.pkgs.boost-python
     python311.pkgs.pygobject3
     finalAttrs.gda
     libarchive
diff --git a/pkgs/by-name/le/ledger/package.nix b/pkgs/by-name/le/ledger/package.nix
index 219de9e88678..a4f070b4c8ab 100644
--- a/pkgs/by-name/le/ledger/package.nix
+++ b/pkgs/by-name/le/ledger/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
+      boost
       gmp
       mpfr
       libedit
@@ -66,18 +67,10 @@ stdenv.mkDerivation rec {
     ++ lib.optionals gpgmeSupport [
       gpgme
     ]
-    ++ (
-      if usePython then
-        [
-          python3
-          (boost.override {
-            enablePython = true;
-            python = python3;
-          })
-        ]
-      else
-        [ boost ]
-    );
+    ++ lib.optionals usePython [
+      python3
+      python3.pkgs.boost-python
+    ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 3521249a6766..198afd866ef4 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -16,20 +16,6 @@
 let
   version = "1.2.19";
 
-  # Make sure we override python, so the correct version is chosen
-  # for the bindings, if overridden
-  boostPython = boost186.override (_: {
-    enablePython = true;
-    python = python311;
-    enableStatic = true;
-    enableShared = false;
-    enableSingleThreaded = false;
-    enableMultiThreaded = true;
-    # So that libraries will be named like 'libboost_system.a' instead
-    # of 'libboost_system-x64.a'.
-    taggedLayout = false;
-  });
-
   opensslStatic = openssl.override (_: {
     static = true;
   });
@@ -43,7 +29,7 @@ stdenv.mkDerivation {
     owner = "arvidn";
     repo = "libtorrent";
     rev = "v${version}";
-    hash = "sha256-HkpaOCBL+0Kc7M9DmnW2dUGC+b60a7n5n3i1SyRfkb4=";
+    hash = "sha256-KxyJmG7PdOjGPe18Dd3nzKI5X7B0MovWN8vq7llFFRc=";
   };
 
   enableParallelBuilding = true;
@@ -56,7 +42,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    boostPython
+    (boost186.withPython python311)
     opensslStatic
     zlib
     python311
@@ -87,8 +73,8 @@ stdenv.mkDerivation {
   configureFlags = [
     "--enable-python-binding"
     "--with-libiconv=yes"
-    "--with-boost=${boostPython.dev}"
-    "--with-boost-libdir=${boostPython.out}/lib"
+    "--with-boost=${lib.getDev boost186}"
+    "--with-boost-libdir=${boost186.withPython python311}/lib"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
index d4371b7720e8..09c41cfa8f13 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -10,24 +10,14 @@
   ncurses,
 }:
 
-let
-  version = "2.0.11";
-
-  # Make sure we override python, so the correct version is chosen
-  boostPython = boost.override {
-    enablePython = true;
-    python = python3;
-  };
-
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rasterbar";
-  inherit version;
+  version = "2.0.11";
 
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-iph42iFEwP+lCWNPiOJJOejISFF6iwkGLY9Qg8J4tyo=";
     fetchSubmodules = true;
   };
@@ -38,7 +28,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    boostPython
+    (boost.withPython python3)
     openssl
   ];
 
@@ -86,4 +76,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 30d0fb69093c..849fce8bcf23 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -6,7 +6,6 @@
   boost,
   python3,
   eigen,
-  python3Packages,
   icestorm,
   trellis,
   llvmPackages,
@@ -17,11 +16,6 @@
 }:
 
 let
-  boostPython = boost.override {
-    python = python3;
-    enablePython = true;
-  };
-
   pname = "nextpnr";
   version = "0.8";
 
@@ -57,9 +51,9 @@ stdenv.mkDerivation rec {
   ] ++ (lib.optional enableGui wrapQtAppsHook);
   buildInputs =
     [
-      boostPython
+      boost
       eigen
-      python3Packages.apycula
+      python3.pkgs.apycula
     ]
     ++ (lib.optional enableGui qtbase)
     ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
@@ -78,7 +72,7 @@ stdenv.mkDerivation rec {
       "-DICESTORM_INSTALL_PREFIX=${icestorm}"
       "-DTRELLIS_INSTALL_PREFIX=${trellis}"
       "-DTRELLIS_LIBDIR=${trellis}/lib/trellis"
-      "-DGOWIN_BBA_EXECUTABLE=${python3Packages.apycula}/bin/gowin_bba"
+      "-DGOWIN_BBA_EXECUTABLE=${python3.pkgs.apycula}/bin/gowin_bba"
       "-DUSE_OPENMP=ON"
       "-DHIMBAECHEL_UARCH=all"
       "-DHIMBAECHEL_GOWIN_DEVICES=all"
diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index be827f530c1c..86e1a9639465 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -69,17 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs =
     [
+      boost
       console-bridge
+      eigen
       jrl-cmakemodules
       urdfdom
     ]
-    ++ lib.optionals (!pythonSupport) [
-      boost
-      eigen
-    ]
     ++ lib.optionals (!pythonSupport && collisionSupport) [ coal ]
     ++ lib.optionals pythonSupport [
-      python3Packages.boost
+      python3Packages.boost-python
       python3Packages.eigenpy
     ]
     ++ lib.optionals (pythonSupport && collisionSupport) [ python3Packages.coal ]
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index f42939b2d906..1a9c914b4ed6 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
 
   # propagatedBuildInputs
+  boost,
   libffi,
   python3,
   readline,
@@ -126,9 +127,9 @@ stdenv.mkDerivation (finalAttrs: {
           click
         ]
       ))
-    ]
-    ++ lib.optionals enablePython [
-      python3.pkgs.boost
+    ] ++ lib.optionals enablePython  [
+      boost
+      (boost.pythonLib python3)
     ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index d7edcbfba414..d090e5bf6af2 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -6,13 +6,14 @@
   bzip2,
   zstd,
   xz,
-  python ? null,
   fixDarwinDylibNames,
   libiconv,
-  libxcrypt,
   sanitiseHeaderPathsHook,
   makePkgconfigItem,
   copyPkgconfigItems,
+  callPackage,
+  runCommandLocal,
+  lndir,
   boost-build,
   fetchpatch,
   which,
@@ -52,7 +53,9 @@
 # We must build at least one type of libraries
 assert enableShared || enableStatic;
 
-assert enableNumpy -> enablePython;
+# Remove the enable* options after the NixOS 25.05 branch off.
+assert lib.asserts.assertMsg (!enablePython) "The `boost.enablePython` flag has been replaced by `boost.pythonLib pythonVer`";
+assert lib.asserts.assertMsg (!enableNumpy) "The `boost.enableNumpy` flag has been replaced by `boost.pythonLib pythonVer`";
 
 let
 
@@ -146,7 +149,7 @@ let
     ++ lib.optional (link != "static") "runtime-link=${runtime-link}"
     ++ lib.optional (variant == "release") "debug-symbols=off"
     ++ lib.optional (toolset != null) "toolset=${toolset}"
-    ++ lib.optional (!enablePython) "--without-python"
+    ++ [ "--without-python" ]
     ++ lib.optional needUserConfig "--user-config=user-config.jam"
     ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
@@ -155,9 +158,7 @@ let
     ++ extraB2Args
   );
 
-in
-
-stdenv.mkDerivation {
+self = stdenv.mkDerivation {
   pname = "boost";
 
   inherit src version;
@@ -216,16 +217,6 @@ stdenv.mkDerivation {
     ++ lib.optional (
       lib.versionAtLeast version "1.81" && lib.versionOlder version "1.88" && stdenv.cc.isClang
     ) ./fix-clang-target.patch
-    ++ lib.optional (lib.versionAtLeast version "1.86" && lib.versionOlder version "1.87") [
-      # Backport fix for NumPy 2 support.
-      (fetchpatch {
-        name = "boost-numpy-2-compatibility.patch";
-        url = "https://github.com/boostorg/python/commit/0474de0f6cc9c6e7230aeb7164af2f7e4ccf74bf.patch";
-        stripLen = 1;
-        extraPrefix = "libs/python/";
-        hash = "sha256-0IHK55JSujYcwEVOuLkwOa/iPEkdAKQlwVWR42p/X2U=";
-      })
-    ]
     ++ lib.optional (version == "1.87.0") [
       # Fix operator<< for shared_ptr and intrusive_ptr
       # https://github.com/boostorg/smart_ptr/issues/115
@@ -253,12 +244,36 @@ stdenv.mkDerivation {
     # a very cryptic error message.
     badPlatforms = [ lib.systems.inspect.patterns.isMips64n32 ];
     maintainers = with maintainers; [ hjones2199 ];
-    broken =
-      enableNumpy && lib.versionOlder version "1.86" && lib.versionAtLeast python.pkgs.numpy.version "2";
   };
 
   passthru = {
     inherit boostBuildPatches;
+    pythonLib = python: callPackage ./python.nix {
+      inherit boost-build python;
+      boost = self;
+    };
+    withPython = python: let
+      pythonLib = self.pythonLib python;
+    in runCommandLocal "boost-combined" {
+      outputs = [
+        "out"
+        "dev"
+      ];
+      propagatedBuildInputs = [
+        self
+      ];
+    }
+      ''
+        mkdir -p $out
+        ${lib.getExe lndir} -silent ${self.out} $out
+        ${lib.getExe lndir} -silent ${lib.getLib pythonLib} $out
+        mkdir -p $dev/lib
+        ${lib.getExe lndir} -silent ${self.dev}/lib $dev/lib
+        ln -s ${lib.getDev pythonLib}/lib/cmake/boost_python-${version}* $dev/lib/cmake/
+        ln -s ${lib.getDev pythonLib}/lib/cmake/boost_numpy-${version}* $dev/lib/cmake/
+        ln -s ${lib.getInclude self}/include $dev/include
+        recordPropagatedDependencies
+      '';
   };
 
   preConfigure =
@@ -297,15 +312,6 @@ stdenv.mkDerivation {
           <ranlib>$RANLIB
         ;
       EOF
-    ''
-    # b2 needs to be explicitly told how to find Python when cross-compiling
-    + lib.optionalString enablePython ''
-      cat << EOF >> user-config.jam
-      using python : : ${python.pythonOnBuildForHost.interpreter}
-        : ${python}/include/python${python.pythonVersion}
-        : ${python}/lib
-        ;
-      EOF
     '';
 
   # Fix compilation to 32-bit ARM with clang in downstream packages
@@ -357,12 +363,7 @@ stdenv.mkDerivation {
     ]
     ++ lib.optional (lib.versionAtLeast version "1.69") zstd
     ++ [ xz ]
-    ++ lib.optional enableIcu icu
-    ++ lib.optionals enablePython [
-      libxcrypt
-      python
-    ]
-    ++ lib.optional enableNumpy python.pkgs.numpy;
+    ++ lib.optional enableIcu icu;
 
   configureScript = "./bootstrap.sh";
   configurePlatforms = [ ];
@@ -411,4 +412,6 @@ stdenv.mkDerivation {
     "dev"
   ];
   setOutputFlags = false;
-}
+};
+in
+  self
diff --git a/pkgs/development/libraries/boost/python.nix b/pkgs/development/libraries/boost/python.nix
new file mode 100644
index 000000000000..11cad04ded9b
--- /dev/null
+++ b/pkgs/development/libraries/boost/python.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  boost,
+  boost-build,
+  libxcrypt,
+  python,
+  fixDarwinDylibNames,
+  toolset ?
+    if stdenv.cc.isClang then
+      "clang"
+    else if stdenv.cc.isGNU then
+      "gcc"
+    else
+      null,
+}:
+let
+  b2Args = lib.concatStringsSep " " (
+    [
+      "--with-python"
+      "--user-config=user-config.jam"
+      "--includedir=${lib.getInclude boost}/include"
+      "--libdir=$out/lib"
+      "-j$NIX_BUILD_CORES"
+      "--layout=system"
+      "variant=release"
+      "debug-symbols=off"
+      "threading=multi"
+      "link=${if stdenv.hostPlatform.isStatic then "static" else "shared"}"
+      "runtime-link=${if stdenv.hostPlatform.isStatic then "static" else "shared"}"
+    ]
+    ++ lib.optional (toolset != null) "toolset=${toolset}"
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "boost.python";
+  inherit (boost) version src;
+  meta = {
+    inherit (boost.meta)
+      homepage
+      description
+      license
+      maintainers
+      platforms
+      ;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches =
+    lib.optional stdenv.hostPlatform.isDarwin ./darwin-no-system-python.patch
+    ++ lib.optional (finalAttrs.version == "1.86.0") [
+      (fetchpatch {
+        name = "boost-python-numpy2-compat.patch";
+        url = "https://github.com/boostorg/python/commit/0474de0f6cc9c6e7230aeb7164af2f7e4ccf74bf.patch";
+        hash = "sha256-0IHK55JSujYcwEVOuLkwOa/iPEkdAKQlwVWR42p/X2U=";
+        stripLen = 1;
+        extraPrefix = "libs/python/";
+      })
+    ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    boost-build
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
+  buildInputs = [
+    libxcrypt
+    python
+    python.pkgs.numpy
+  ];
+
+  propagatedBuildInputs = [ boost ];
+
+  enableParallelBuilding = true;
+
+  # b2 needs to be explicitly told how to find Python when cross-compiling
+  preConfigure = ''
+    cat << EOF >> user-config.jam
+    import toolset : using ;
+    using python : : ${python.pythonOnBuildForHost.interpreter}
+      : ${python}/include/python${python.pythonVersion}
+      : ${python}/lib
+      ;
+    EOF
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    b2 ${b2Args}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    b2 ${b2Args} install || true
+    moveToOutput "lib/${python.libPrefix}" "$numpy"
+
+    mkdir $TMPDIR/lib
+    mv $out/lib/libboost* $TMPDIR/lib/
+    mv $TMPDIR/lib/libboost_python* $out/lib
+    mv $TMPDIR/lib/libboost_numpy* $out/lib
+
+    runHook postInstall
+  '';
+
+  postFixup =
+    ''
+      mv $dev/lib/cmake $TMPDIR
+
+      for lib in python numpy; do
+        substituteInPlace $TMPDIR/cmake/boost_$lib-${finalAttrs.version}/boost_$lib-config.cmake \
+          --replace-fail "get_filename_component(_BOOST_LIBDIR \"\''${_BOOST_CMAKEDIR}/../\" ABSOLUTE)" \
+                         "get_filename_component(_BOOST_LIBDIR \"\''${_BOOST_CMAKEDIR}/../../../''${out#${builtins.storeDir}/}/lib/\" ABSOLUTE)" \
+          --replace-fail "include(\''${CMAKE_CURRENT_LIST_DIR}/../BoostDetectToolset-1.87.0.cmake)" \
+                         "include(\''${_BOOST_CMAKEDIR}/../../..${builtins.substring (builtins.stringLength builtins.storeDir) 99999 (lib.getDev boost)}/lib/cmake/BoostDetectToolset-1.87.0.cmake)"
+      done
+
+      mkdir $dev/lib/cmake
+      mv $TMPDIR/cmake/boost_python-${finalAttrs.version} $dev/lib/cmake/
+      mv $TMPDIR/cmake/boost_numpy-${finalAttrs.version} $dev/lib/cmake/
+
+      ln -s ${lib.getInclude boost}/include $dev/include
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${lib.getLib boost}/lib $out/lib/*.so.*
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      find $out/lib -type f -name '*.dylib' -exec install_name_tool -add_rpath $out/lib "{}" \;
+      find $out/lib -type f -name '*.dylib' -exec install_name_tool -add_rpath ${lib.getLib boost}/lib "{}" \;
+    ''
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      $RANLIB "$out/lib/"*.a
+    '';
+
+  setOutputFlags = false;
+})
diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
index ec9360729fcd..2c7c3ca6a561 100644
--- a/pkgs/development/libraries/valhalla/default.nix
+++ b/pkgs/development/libraries/valhalla/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    (boost.withPython python3)
     cxxopts
     lz4
     (python3.withPackages (ps: [ ps.pybind11 ]))
diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 746e3a6a2d3e..3e3fe747f3aa 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -12,7 +12,7 @@
   scipy,
 
   # buildInputs
-  boost,
+  boost-python,
 
   # propagatedBuildInputs
   eigen,
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     scipy
   ];
 
-  buildInputs = [ boost ];
+  buildInputs = [ boost-python ];
 
   propagatedBuildInputs = [
     eigen
diff --git a/pkgs/development/python-modules/gattlib/default.nix b/pkgs/development/python-modules/gattlib/default.nix
index a3f3a0d16e90..908110763eb0 100644
--- a/pkgs/development/python-modules/gattlib/default.nix
+++ b/pkgs/development/python-modules/gattlib/default.nix
@@ -11,7 +11,7 @@
   python,
   setuptools,
   bluez,
-  boost,
+  boost-python,
   glib,
 }:
 
@@ -51,7 +51,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     bluez
-    boost
+    boost-python
     glib
   ];
 
diff --git a/pkgs/development/python-modules/gfal2-python/default.nix b/pkgs/development/python-modules/gfal2-python/default.nix
index 6f4e9bad548c..e31f445ca405 100644
--- a/pkgs/development/python-modules/gfal2-python/default.nix
+++ b/pkgs/development/python-modules/gfal2-python/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  boost,
+  boost-python,
   gfal2,
   glib,
   pythonAtLeast,
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     pkg-config
   ];
   buildInputs = [
-    boost
+    boost-python
     gfal2
     glib
   ];
diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 3cc2c2394f64..084f3bf5567c 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -23,12 +23,10 @@
   sparsehash,
   gitUpdater,
 }:
-
 let
-  boost' = boost.override {
-    enablePython = true;
-    inherit python;
-  };
+
+  boost' = boost.withPython python;
+
 in
 buildPythonPackage rec {
   pname = "graph-tool";
diff --git a/pkgs/development/python-modules/medpy/default.nix b/pkgs/development/python-modules/medpy/default.nix
index 8a3891bef272..f630d0958d61 100644
--- a/pkgs/development/python-modules/medpy/default.nix
+++ b/pkgs/development/python-modules/medpy/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   setuptools,
   unittestCheckHook,
-  boost,
+  boost-python,
   numpy,
   scipy,
   simpleitk,
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    boost
+    boost-python
     numpy
     scipy
     simpleitk
diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
index 526e216a2309..8c6d1464d8a0 100644
--- a/pkgs/development/python-modules/metawear/default.nix
+++ b/pkgs/development/python-modules/metawear/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   cython,
-  boost,
   bluez,
+  distutils,
   nlohmann_json,
   pyserial,
   requests,
@@ -24,8 +24,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [ cython ];
 
   buildInputs = [
-    boost
     bluez
+    distutils
     nlohmann_json
   ];
 
diff --git a/pkgs/development/python-modules/opencamlib/default.nix b/pkgs/development/python-modules/opencamlib/default.nix
index 82b817adae30..a8c0b3ccd014 100644
--- a/pkgs/development/python-modules/opencamlib/default.nix
+++ b/pkgs/development/python-modules/opencamlib/default.nix
@@ -7,7 +7,7 @@
   ninja,
   stdenv,
   llvmPackages,
-  boost,
+  boost-python,
   python,
 }:
 
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    boost
+    boost-python
   ] ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 79261e4bd95e..81fa692980e4 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -1,7 +1,7 @@
 {
   alembic,
   bison,
-  boost,
+  boost-python,
   buildPythonPackage,
   cmake,
   distutils,
@@ -140,7 +140,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs =
     [
-      boost
+      boost-python
       jinja2
       numpy
       opensubdiv
diff --git a/pkgs/development/python-modules/py3exiv2/default.nix b/pkgs/development/python-modules/py3exiv2/default.nix
index c01eaaf57fea..9ea3d0967a8d 100644
--- a/pkgs/development/python-modules/py3exiv2/default.nix
+++ b/pkgs/development/python-modules/py3exiv2/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  boost,
+  boost-python,
   buildPythonPackage,
   exiv2,
   fetchPypi,
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   '';
 
   buildInputs = [
-    boost
+    boost-python
     exiv2
   ];
 
diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index 1c1933537a00..c279d6a5f6aa 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage rec {
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
   propagatedNativeBuildInputs = [ setupHook ];
 
+  checkInputs = [ boost ];
+
   dontUseCmakeBuildDir = true;
 
   # Don't build tests if not needed, read the doInstallCheck value at runtime
@@ -58,7 +60,7 @@ buildPythonPackage rec {
   '';
 
   cmakeFlags = [
-    "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
+    "-DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON"
     "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
   ] ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [ "-DPYBIND11_CXX_STANDARD=-std=c++17" ];
 
diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index 0ffc210d54ae..79c8981d50d9 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -17,6 +17,8 @@
   lib,
 }:
 let
+  boostWithPython = boost.withPython python;
+
   compyte = import ./compyte.nix { inherit mkDerivation fetchFromGitHub; };
 
   inherit (cudaPackages) cudatoolkit;
@@ -32,8 +34,8 @@ buildPythonPackage rec {
   };
 
   preConfigure = with lib.versions; ''
-    ${python.pythonOnBuildForHost.interpreter} configure.py --boost-inc-dir=${boost.dev}/include \
-                          --boost-lib-dir=${boost}/lib \
+    ${python.pythonOnBuildForHost.interpreter} configure.py --boost-inc-dir=${lib.getInclude boostWithPython}/include \
+                          --boost-lib-dir=${lib.getLib boostWithPython}/lib \
                           --no-use-shipped-boost \
                           --boost-python-libname=boost_python${major python.version}${minor python.version} \
                           --cuda-root=${cudatoolkit}
diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
index 579513a9e9ca..0d70693e720c 100644
--- a/pkgs/development/python-modules/pyftgl/default.nix
+++ b/pkgs/development/python-modules/pyftgl/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   stdenv,
   setuptools,
-  boost,
+  boost-python,
   freetype,
   ftgl,
   libGLU,
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     '';
 
   buildInputs = [
-    boost
+    boost-python
     freetype
     ftgl
     libGLU
diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index b3021288d6a0..c7781c23f6d7 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -26,7 +26,10 @@
   sparsehash,
 }:
 
-buildPythonPackage rec {
+let
+  boostWithPython = boost.withPython python;
+in
+buildPythonPackage {
   pname = "python-mapnik";
   version = "3.0.16-unstable-2024-02-22";
   pyproject = true;
@@ -51,8 +54,6 @@ buildPythonPackage rec {
     ./python-mapnik_std_optional.patch
   ];
 
-  stdenv = python.stdenv;
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
@@ -61,8 +62,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    mapnik
-    boost
+    boostWithPython
     cairo
     harfbuzz
     icu
@@ -70,11 +70,12 @@ buildPythonPackage rec {
     libpng
     libtiff
     libwebp
-    proj
-    zlib
     libxml2
+    mapnik
+    proj
     sqlite
     sparsehash
+    zlib
   ];
 
   propagatedBuildInputs = [
@@ -86,13 +87,14 @@ buildPythonPackage rec {
 
   disabled = isPyPy;
 
-  preBuild = ''
-    export BOOST_PYTHON_LIB="boost_python${"${lib.versions.major python.version}${lib.versions.minor python.version}"}"
-    export BOOST_THREAD_LIB="boost_thread"
-    export BOOST_SYSTEM_LIB="boost_system"
-    export PYCAIRO=true
-    export XMLPARSER=libxml2
-  '';
+  env = {
+    LDFLAGS = "-L ${lib.getLib boost}/lib -L ${lib.getLib boostWithPython}/lib";
+    BOOST_PYTHON_LIB = "boost_python${lib.versions.major python.version}${lib.versions.minor python.version}";
+    BOOST_THREAD_LIB = "boost_thread";
+    BOOST_SYSTEM_LIB = "boost_system";
+    PYCAIRO = true;
+    XMLPARSER = "libxml2";
+  };
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -101,7 +103,7 @@ buildPythonPackage rec {
       # import from $out
       rm -r mapnik
     ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    + lib.optionalString python.stdenv.hostPlatform.isDarwin ''
       # Replace the hardcoded /tmp references with $TMPDIR
       sed -i "s,/tmp,$TMPDIR,g" test/python_tests/*.py
     '';
@@ -112,11 +114,12 @@ buildPythonPackage rec {
       "test_geometry_type"
       "test_passing_pycairo_context_pdf"
       "test_pdf_printing"
+      "test_raster_warping"
       "test_render_with_scale_factor"
       "test_raster_warping"
       "test_pycairo_svg_surface1"
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ++ lib.optionals python.stdenv.hostPlatform.isDarwin [
       "test_passing_pycairo_context_png"
       "test_passing_pycairo_context_svg"
       "test_pycairo_pdf_surface1"
diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 77cd25503084..8cd694aa85e1 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   cmake,
   comic-neue,
-  boost,
+  boost-python,
   catch2_3,
   inchi,
   cairo,
@@ -45,7 +45,6 @@ let
       hash = "sha256-tQB4wqza9rlSoy4Uj9bA99ddawjxGyN9G7DYbcv/Qdo=";
     };
   };
-  boost' = boost.override { enableNumpy = true; };
 in
 buildPythonPackage rec {
   pname = "rdkit";
@@ -88,7 +87,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    boost'
+    boost-python
     cairo
     catch2_3
     coordgenlibs
diff --git a/pkgs/development/python-modules/vowpalwabbit/default.nix b/pkgs/development/python-modules/vowpalwabbit/default.nix
index 10187ec4eb33..60bafae7d6a3 100644
--- a/pkgs/development/python-modules/vowpalwabbit/default.nix
+++ b/pkgs/development/python-modules/vowpalwabbit/default.nix
@@ -5,8 +5,10 @@
   buildPythonPackage,
   cmake,
   python,
+  boost-python,
   zlib,
   ncurses,
+  distutils,
   docutils,
   pygments,
   numpy,
@@ -27,22 +29,35 @@ buildPythonPackage rec {
     hash = "sha256-Yyqm3MlW6UL+bCufFfzWg9mBBQNhLxR+g++ZrQ6qM/E=";
   };
 
+  patches = [ ./fix-supplied-rapidjson.patch ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
+    boost-python
+    distutils
     docutils
     ncurses
     pygments
-    python.pkgs.boost
     zlib.dev
     spdlog
     fmt
     rapidjson
   ];
 
-  # As we disable configure via cmake, pass explicit global options to enable
-  # spdlog and fmt packages
-  setupPyGlobalFlags = [ "--cmake-options=-DSPDLOG_SYS_DEP=ON;-DFMT_SYS_DEP=ON" ];
+  # cmakeFlags are passed through setup.py, as that is the one invoking CMake
+  # instead of the derivation's builder.
+  setupPyGlobalFlags =
+    let
+      cmake-options = lib.concatStringsSep ";" [
+        "-DFMT_SYS_DEP:BOOL=ON"
+        "-DRAPIDJSON_SYS_DEP:BOOL=ON"
+        "-DSPDLOG_SYS_DEP:BOOL=ON"
+        "-DVW_BOOST_MATH_SYS_DEP:BOOL=ON"
+        "-DVW_ZLIB_SYS_DEP:BOOL=ON"
+      ];
+    in
+    [ "--cmake-options=\"${cmake-options}\"" ];
 
   propagatedBuildInputs = [
     numpy
@@ -56,7 +71,7 @@ buildPythonPackage rec {
 
   # Python ctypes.find_library uses DYLD_LIBRARY_PATH.
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export DYLD_LIBRARY_PATH="${python.pkgs.boost}/lib"
+    export DYLD_LIBRARY_PATH="${lib.getLib boost-python}/lib"
   '';
 
   checkPhase = ''
@@ -67,7 +82,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Vowpal Wabbit is a fast machine learning library for online learning, and this is the python wrapper for the project";
-    homepage = "https://github.com/JohnLangford/vowpal_wabbit";
+    homepage = "https://vowpalwabbit.org/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ teh ];
     # Test again when new version is released
diff --git a/pkgs/development/python-modules/vowpalwabbit/fix-supplied-rapidjson.patch b/pkgs/development/python-modules/vowpalwabbit/fix-supplied-rapidjson.patch
new file mode 100644
index 000000000000..7b5ec9af71ef
--- /dev/null
+++ b/pkgs/development/python-modules/vowpalwabbit/fix-supplied-rapidjson.patch
@@ -0,0 +1,13 @@
+diff --git a/ext_libs/ext_libs.cmake b/ext_libs/ext_libs.cmake
+index e03de8690..f8acddd7e 100644
+--- a/ext_libs/ext_libs.cmake
++++ b/ext_libs/ext_libs.cmake
+@@ -37,8 +37,6 @@ endif()
+ if(RAPIDJSON_SYS_DEP)
+   # Since EXACT is not specified, any version compatible with 1.1.0 is accepted (>= 1.1.0)
+   find_package(RapidJSON 1.1.0 CONFIG REQUIRED)
+-  add_library(RapidJSON INTERFACE)
+-  target_include_directories(RapidJSON INTERFACE ${RapidJSON_INCLUDE_DIRS} ${RAPIDJSON_INCLUDE_DIRS})
+ else()
+   add_library(RapidJSON INTERFACE)
+   target_include_directories(RapidJSON SYSTEM INTERFACE "${CMAKE_CURRENT_LIST_DIR}/rapidjson/include")
diff --git a/pkgs/kde/gear/kopeninghours/default.nix b/pkgs/kde/gear/kopeninghours/default.nix
index 7cb81e62ee78..f94e2133cf4b 100644
--- a/pkgs/kde/gear/kopeninghours/default.nix
+++ b/pkgs/kde/gear/kopeninghours/default.nix
@@ -15,10 +15,7 @@ mkKdeDerivation {
   ];
   extraBuildInputs = [
     qtdeclarative
-    (boost.override {
-      enablePython = true;
-      python = python3;
-    })
+    (boost.withPython python3)
     python3
   ];
 }
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 69a1b4be2ec7..c9ee982a48f2 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -310,11 +310,6 @@ let
       };
   };
 
-  boost' = boost183.override {
-    enablePython = true;
-    inherit python;
-  };
-
   # TODO: split this off in build and runtime environment
   ceph-python-env = python.withPackages (
     ps: with ps; [
@@ -428,7 +423,7 @@ rec {
       ++ [
         arrow-cpp
         babeltrace
-        boost'
+        (boost183.withPython python)
         bzip2
         # Adding `ceph-python-env` here adds the env's `site-packages` to `PYTHONPATH` during the build.
         # This is important, otherwise the build system may not find the Python deps and then
diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
index ecab0d9c0fab..8ec1424a2aa4 100644
--- a/pkgs/tools/misc/calamares/default.nix
+++ b/pkgs/tools/misc/calamares/default.nix
@@ -62,7 +62,7 @@ mkDerivation rec {
     extra-cmake-modules
   ];
   buildInputs = [
-    boost
+    (boost.withPython python3)
     kparts.dev
     kpmcore.out
     kservice.dev
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 040cb2f078bc..64d1365e4676 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1986,12 +1986,7 @@ with pkgs;
       '';
     });
 
-  calamares = libsForQt5.callPackage ../tools/misc/calamares {
-    boost = boost.override {
-      enablePython = true;
-      python = python3;
-    };
-  };
+  calamares = libsForQt5.callPackage ../tools/misc/calamares { };
   calamares-nixos = lowPrio (calamares.override { nixos-extensions = true; });
   candle = libsForQt5.callPackage ../applications/misc/candle { };
 
@@ -9603,10 +9598,6 @@ with pkgs;
   valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
 
   valhalla = callPackage ../development/libraries/valhalla {
-    boost = boost.override {
-      enablePython = true;
-      python = python3;
-    };
     protobuf = protobuf_21.override {
       abseil-cpp = abseil-cpp_202103.override {
         cxxStandard = "17";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52becd9e4a4f..e0ba63d27c4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2025,18 +2025,9 @@ self: super: with self; {
 
   booleanoperations = callPackage ../development/python-modules/booleanoperations { };
 
-  # Build boost for this specific Python version
-  # TODO: use separate output for libboost_python.so
-  boost = toPythonModule (
-    pkgs.boost.override {
-      inherit (self) python numpy;
-      enablePython = true;
-    }
-  );
+  boost-histogram = callPackage ../development/python-modules/boost-histogram { };
 
-  boost-histogram = callPackage ../development/python-modules/boost-histogram {
-    inherit (pkgs) boost;
-  };
+  boost-python = toPythonModule (pkgs.boost.pythonLib python);
 
   borb = callPackage ../development/python-modules/borb { };
 
@@ -2225,7 +2216,7 @@ self: super: with self; {
   caffe = toPythonModule (
     pkgs.caffe.override {
       pythonSupport = true;
-      inherit (self) python numpy boost;
+      inherit (self) python numpy;
     }
   );
 
@@ -14561,12 +14552,8 @@ self: super: with self; {
       proj
       zlib
       ;
-    boost = pkgs.boost.override {
-      enablePython = true;
-      inherit python;
-    };
     harfbuzz = pkgs.harfbuzz.override { withIcu = true; };
-    mapnik = pkgs.mapnik.override { inherit boost harfbuzz; };
+    mapnik = pkgs.mapnik.override { inherit harfbuzz; };
   };
 
   python-markdown-math = callPackage ../development/python-modules/python-markdown-math { };
@@ -15302,12 +15289,7 @@ self: super: with self; {
 
   rdflib = callPackage ../development/python-modules/rdflib { };
 
-  rdkit = callPackage ../development/python-modules/rdkit {
-    boost = pkgs.boost.override {
-      enablePython = true;
-      inherit python;
-    };
-  };
+  rdkit = callPackage ../development/python-modules/rdkit { };
 
   re-assert = callPackage ../development/python-modules/re-assert { };
 
