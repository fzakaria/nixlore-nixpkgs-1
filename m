From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] qt5.qtwebengine: update cross compilation support
Date: Mon, 13 Nov 2023 22:01:31 +0000
Message-ID: <267311.patch.9b5279db6b7f@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/9b5279db6b7fd67687523ab6f329ee05ca9dcf85
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.15/default.nix           |   2 +-
 .../qt-5/5.15/qtwebengine-cross-build.patch   | 149 +++++++++++++
 .../libraries/qt-5/modules/qtwebengine.nix    | 204 +++++++++---------
 3 files changed, 254 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtwebengine-cross-build.patch

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index c74d73198e5e..467dda6b529a 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -198,6 +198,7 @@ let
       # See: https://bugreports.qt.io/browse/QTBUG-124375
       # Backport of: https://code.qt.io/cgit/qt/qtwebengine-chromium.git/commit/?id=a766045f65f934df3b5f1aa63bc86fbb3e003a09
       ./qtwebengine-ninja-1.12.patch
+      ./qtwebengine-cross-build.patch
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       ./qtwebengine-darwin-no-platform-check.patch
@@ -337,7 +338,6 @@ let
         stdenv = if stdenv.cc.isClang then llvmPackages_19.stdenv else stdenv;
         inherit (srcs.qtwebengine) version;
         inherit (darwin) bootstrap_cmds;
-        python = python3;
       };
       qtwebglplugin = callPackage ../modules/qtwebglplugin.nix { };
       qtwebkit = callPackage ../modules/qtwebkit.nix { };
diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-cross-build.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-cross-build.patch
new file mode 100644
index 000000000000..81e18bbc6510
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtwebengine-cross-build.patch
@@ -0,0 +1,149 @@
+commit 8d8892f237a510a614311e37ebcc4d70b71b7924
+Author:     eryngion <eryngion@protonmail.com>
+AuthorDate: Fri Dec 1 10:59:02 2023 +0300
+
+    Use buildBuld version of stdenv.cc in the "host" toolchain for chromium
+    
+    Chromium builds some tools for itself as a part of its build process.
+    Those tools don't end up in outputs of Nix packages, so we can actually
+    just compile them for the buildPlatform.
+    
+    It is mostly a Nixified version of this patch
+    https://github.com/meta-qt5/meta-qt5/raw/9537acc9fdd07f2dae6ea562eed34ba41ccde39d/recipes-qt/qt5/qtwebengine/0001-Force-host-toolchain-configuration.patch
+    Plus a small change that allows v8_snapshot_toolchain to properly find ICU
+    on the buildPlatform instead of resorting to the bundled ICU as done in
+    https://github.com/meta-qt5/meta-qt5/blob/9537acc9fdd07f2dae6ea562eed34ba41ccde39d/recipes-qt/qt5/qtwebengine/chromium/0010-chromium-icu-use-system-library-only-targets.patch
+    
+    The original commentary of the first patch is below:
+    
+    From: Samuli Piippo <samuli.piippo@qt.io>
+    Date: Wed, 15 Mar 2017 13:53:28 +0200
+    Subject: [PATCH] Force host toolchain configuration
+    
+    Force gcc/g++ to be used for parts using host toolchain, since
+    the option(host_build) does not work in yocto builds.
+    
+    Don't use QT_ARCH for the host architecture, since that's always
+    the target architecture in bitbake builds, instead ask specifically
+    for the qmakes's host architecture.
+    
+    Upstream-Status: Inappropriate [OE specific]
+    Signed-off-by: Samuli Piippo <samuli.piippo@qt.io>
+
+diff --git a/mkspecs/features/functions.prf b/mkspecs/features/functions.prf
+index 7f63058..6b658e8 100644
+--- a/mkspecs/features/functions.prf
++++ b/mkspecs/features/functions.prf
+@@ -109,6 +109,7 @@ defineReplace(gnArch) {
+     contains(qtArch, "x86_64"): return(x64)
+     contains(qtArch, "arm"): return(arm)
+     contains(qtArch, "arm64"): return(arm64)
++    contains(qtArch, "aarch64"): return(arm64)
+     contains(qtArch, "mips"): return(mipsel)
+     contains(qtArch, "mips64"): return(mips64el)
+     contains(qtArch, "mips64el"): return(mips64el)
+diff --git a/src/buildtools/config/linux.pri b/src/buildtools/config/linux.pri
+index 7507d51..5bc9c1b 100644
+--- a/src/buildtools/config/linux.pri
++++ b/src/buildtools/config/linux.pri
+@@ -118,7 +118,7 @@ contains(QT_ARCH, "mips") {
+ 
+ host_build {
+     gn_args += custom_toolchain=\"$$QTWEBENGINE_OUT_ROOT/src/toolchain:host\"
+-    GN_HOST_CPU = $$gnArch($$QT_ARCH)
++    GN_HOST_CPU = $$gnArch($$QMAKE_HOST.arch)
+     gn_args += host_cpu=\"$$GN_HOST_CPU\"
+     # Don't bother trying to use system libraries in this case
+     gn_args += use_glib=false
+@@ -138,7 +138,7 @@ host_build {
+         # Strip '>2 /dev/null' from $$pkgConfigExecutable()
+         PKGCONFIG = $$first($$list($$pkgConfigExecutable()))
+         gn_args += pkg_config=\"$$PKGCONFIG\"
+-        PKG_CONFIG_HOST = $$(GN_PKG_CONFIG_HOST)
++        PKG_CONFIG_HOST = $$(PKG_CONFIG_FOR_BUILD)
+         pkgConfigLibDir = $$(PKG_CONFIG_LIBDIR)
+         pkgConfigSysrootDir = $$(PKG_CONFIG_SYSROOT_DIR)
+         isEmpty(PKG_CONFIG_HOST): cross_compile {
+diff --git a/src/buildtools/configure_host.pro b/src/buildtools/configure_host.pro
+index dd0d3e3..8703801 100644
+--- a/src/buildtools/configure_host.pro
++++ b/src/buildtools/configure_host.pro
+@@ -4,7 +4,7 @@ TEMPLATE = aux
+ # Pick up the host toolchain
+ option(host_build)
+ 
+-GN_HOST_CPU = $$gnArch($$QT_ARCH)
++GN_HOST_CPU = $$gnArch($$QMAKE_HOST.arch)
+ !isEmpty(QT_TARGET_ARCH): GN_TARGET_CPU = $$gnArch($$QT_TARGET_ARCH)
+ else: GN_TARGET_CPU = $$GN_HOST_CPU
+ GN_OS = $$gnOS()
+@@ -23,20 +23,17 @@ contains(GN_TARGET_CPU, "arm")|contains(GN_TARGET_CPU, "mipsel")|contains(GN_TAR
+     else: contains(GN_V8_HOST_CPU, mips64el): GN_V8_HOST_CPU = "mipsel"
+ }
+ 
+-GN_HOST_EXTRA_CPPFLAGS = $$(GN_HOST_TOOLCHAIN_EXTRA_CPPFLAGS)
+-
+ # We always use the gcc_toolchain, because clang_toolchain is just
+ # a broken wrapper around it for Google's custom clang binaries.
+ GN_CONTENTS = \
+ "import(\"//build/config/sysroot.gni\")" \
+ "import(\"//build/toolchain/gcc_toolchain.gni\")" \
+ "gcc_toolchain(\"host\") {" \
+-"  cc = \"$$which($$QMAKE_CC)\" " \
+-"  cxx = \"$$which($$QMAKE_CXX)\" " \
+-"  ld = \"$$which($$QMAKE_LINK)\" " \
+-"  ar = \"$$which(ar)\" " \
+-"  nm = \"$$which(nm)\" " \
+-"  extra_cppflags = \"$$GN_HOST_EXTRA_CPPFLAGS\" " \
++"  cc = \"$$which($$(CC_FOR_BUILD))\" " \
++"  cxx = \"$$which($$(CXX_FOR_BUILD))\" " \
++"  ld = \"$$which($$(CXX_FOR_BUILD))\" " \
++"  ar = \"$$which($$(AR_FOR_BUILD))\" " \
++"  nm = \"$$which($$(NM_FOR_BUILD))\" " \
+ "  toolchain_args = { " \
+ "    current_os = \"$$GN_OS\" " \
+ "    current_cpu = \"$$GN_HOST_CPU\" " \
+@@ -45,11 +42,11 @@ GN_CONTENTS = \
+ "  } " \
+ "}" \
+ "gcc_toolchain(\"v8_snapshot\") {" \
+-"  cc = \"$$which($$QMAKE_CC)\" " \
+-"  cxx = \"$$which($$QMAKE_CXX)\" " \
+-"  ld = \"$$which($$QMAKE_LINK)\" " \
+-"  ar = \"$$which(ar)\" " \
+-"  nm = \"$$which(nm)\" " \
++"  cc = \"$$which($$(CC_FOR_BUILD))\" " \
++"  cxx = \"$$which($$(CXX_FOR_BUILD))\" " \
++"  ld = \"$$which($$(CXX_FOR_BUILD))\" " \
++"  ar = \"$$which($$(AR_FOR_BUILD))\" " \
++"  nm = \"$$which($$(NM_FOR_BUILD))\" " \
+ "  toolchain_args = { " \
+ "    current_os = \"$$GN_OS\" " \
+ "    current_cpu = \"$$GN_V8_HOST_CPU\" " \
+diff --git a/src/buildtools/gn.pro b/src/buildtools/gn.pro
+index f94694d..8035d5a 100644
+--- a/src/buildtools/gn.pro
++++ b/src/buildtools/gn.pro
+@@ -19,9 +19,8 @@ build_pass|!debug_and_release {
+             gn_bootstrap = $$system_path($$absolute_path(gn/build/gen.py, $$src_3rd_party_dir))
+ 
+             gn_gen_args = --no-last-commit-position --out-path $$out_path \
+-                          --cc \"$$which($$QMAKE_CC)\" --cxx \"$$which($$QMAKE_CXX)\" \
+-                          --ld \"$$which($$QMAKE_LINK)\"
+-            !isEmpty(QMAKE_AR): gn_gen_args += --ar \"$$which($$first(QMAKE_AR))\"
++                          --cc \"$$which($$(CC_FOR_BUILD))\" --cxx \"$$which($$(CXX_FOR_BUILD))\" \
++                          --ld \"$$which($$(CXX_FOR_BUILD))\" --ar \"$$which($$(AR_FOR_BUILD))\"
+ 
+             msvc:!clang_cl: gn_gen_args += --use-lto
+ 
+--- a/src/3rdparty/chromium/build/config/linux/pkg_config.gni
++++ b/src/3rdparty/chromium/build/config/linux/pkg_config.gni
+@@ -91,7 +91,7 @@
+   assert(defined(invoker.packages),
+          "Variable |packages| must be defined to be a list in pkg_config.")
+   config(target_name) {
+-    if (host_toolchain == current_toolchain) {
++    if (default_toolchain != current_toolchain) {
+       args = host_pkg_config_args + invoker.packages
+     } else {
+       args = pkg_config_args + invoker.packages
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 742e51a5e41a..11cfc9435b94 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -6,19 +6,17 @@
   qtwebchannel,
   fetchpatch,
   fetchpatch2,
+  srcs,
 
   bison,
   flex,
   gperf,
   ninja,
   pkg-config,
-  python,
   which,
   nodejs,
   perl,
   buildPackages,
-  pkgsBuildTarget,
-  pkgsBuildBuild,
 
   libxdamage,
   libxcomposite,
@@ -57,7 +55,6 @@
   pciutils,
   systemd,
   enableProprietaryCodecs ? true,
-  gn,
   cctools,
   cups,
   bootstrap_cmds,
@@ -71,27 +68,56 @@
   pipewireSupport ? stdenv.hostPlatform.isLinux,
   pipewire,
   postPatch ? "",
-  nspr,
-  lndir,
 }:
 
 let
-  # qtwebengine expects to find an executable in $PATH which runs on
-  # the build platform yet knows about the host `.pc` files.  Most
-  # configury allows setting $PKG_CONFIG to point to an
-  # arbitrarily-named script which serves this purpose; however QT
-  # insists that it is named `pkg-config` with no target prefix.  So
-  # we re-wrap the host platform's pkg-config.
-  pkg-config-wrapped-without-prefix = stdenv.mkDerivation {
-    name = "pkg-config-wrapper-without-target-prefix";
-    dontUnpack = true;
-    dontBuild = true;
-    installPhase = ''
-      mkdir -p $out/bin
-      ln -s '${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config' $out/bin/pkg-config
-    '';
-  };
+  isCrossBuild = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
+
+  # qtwebengine requires its own very particular specially patched for qt version of gn
+  gnQtWebengine =
+    with srcs.qtwebengine;
+    buildPackages.gn.overrideAttrs {
+      pname = "gn-qtwebengine";
+      inherit src version;
+      sourceRoot = "${src.name}/src/3rdparty/gn";
+      configurePhase = ''
+        # using $CXX as ld because the script uses --gc-sections, and ld doesn't recognize it.
+        # on a related note, here we can see as QT developers intentionally de-standardize build tools:
+        # https://github.com/qt/qtwebengine-chromium/commit/0e7e61966f9215babb0d4b32d97b9c0b73db1ca9
+        python build/gen.py --no-last-commit-position --cc $CC --cxx $CXX --ld $CXX --ar $AR
+      '';
+      buildPhase = ''
+        ninja -j $NIX_BUILD_CORES -C out gn
+      '';
+    };
 
+  # Overriding stdenv seems to be a common thing for qt5 scope, so I'm using the
+  # "__spliced or" construction here instead of pkgsBuildBuild.
+  stdenvForBuildPlatform = stdenv.__spliced.buildBuild or stdenv;
+
+  cflagsForPlatform =
+    stdenv:
+    toString (
+      [ "-w " ]
+      ++ lib.optionals stdenv.cc.isGNU [
+        # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
+        "-Wno-class-memaccess"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.gcc.arch or "" == "sandybridge") [
+        # it fails when compiled with -march=sandybridge https://github.com/NixOS/nixpkgs/pull/59148#discussion_r276696940
+        # TODO: investigate and fix properly
+        "-march=westmere"
+      ]
+      ++ lib.optionals stdenv.cc.isClang [
+        "-Wno-elaborated-enum-base"
+        # 5.15.17: need to silence these two warnings
+        # https://trac.macports.org/ticket/70850
+        "-Wno-enum-constexpr-conversion"
+        "-Wno-unused-but-set-variable"
+        # Clang 19
+        "-Wno-error=missing-template-arg-list-after-template-kw"
+      ]
+    );
 in
 
 qtModule (
@@ -103,23 +129,52 @@ qtModule (
       gperf
       ninja
       pkg-config
-      (python.withPackages (ps: [ ps.html5lib ]))
+      (buildPackages.python3.withPackages (ps: [ ps.html5lib ]))
       which
-      gn
+      gnQtWebengine
       nodejs
     ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      perl
-      lndir
-      (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtbase)
-      pkgsBuildBuild.pkg-config
-      (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtquickcontrols)
-      pkg-config-wrapped-without-prefix
-    ]
     ++ lib.optional stdenv.hostPlatform.isDarwin [
       bootstrap_cmds
       xcbuild
+
+      # FIXME These dependencies shouldn't be needed but can't find a way
+      # around it. Chromium pulls this in while bootstrapping GN.
+      cctools.libtool
+
+      # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
+      # to get some information about the host platform.
+      (writeScriptBin "sw_vers" ''
+        #!${stdenv.shell}
+
+        while [ $# -gt 0 ]; do
+          case "$1" in
+            -buildVersion) echo "17E199";;
+          *) break ;;
+
+          esac
+          shift
+        done
+      '')
     ];
+
+    # For "host" builds in chromium. Only cc in depsBuildBuild will produce
+    # _FOR_BUILD env variables that are used in qtwebengine-cross-build.patch.
+    depsBuildBuild = [
+      stdenvForBuildPlatform.cc
+      pkg-config
+      zlib
+      nss
+      icu
+      # apparently chromium doesn't care if these deps are non-functional on the buildPlatform
+      # but build fails if pkg-config can't find them
+      libjpeg
+      libpng
+      libwebp
+      freetype
+      harfbuzz
+    ];
+    strictDeps = true;
     doCheck = true;
     outputs = [
       "bin"
@@ -261,6 +316,9 @@ qtModule (
     postPatch = ''
       # Patch Chromium build tools
       (
+        # Force configure to accept qtwebengine's own version of gn when passed from outside
+        substituteInPlace configure.pri --replace 'qtLog("Gn version too old")' 'return(true)'
+
         cd src/3rdparty/chromium;
 
         # Manually fix unsupported shebangs
@@ -305,57 +363,24 @@ qtModule (
     + postPatch;
 
     env = {
-      NIX_CFLAGS_COMPILE = toString (
-        lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-          "-w "
-        ]
-        ++ lib.optionals stdenv.cc.isGNU [
-          # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
-          "-Wno-class-memaccess"
-        ]
-        ++ lib.optionals (stdenv.hostPlatform.gcc.arch or "" == "sandybridge") [
-          # it fails when compiled with -march=sandybridge https://github.com/NixOS/nixpkgs/pull/59148#discussion_r276696940
-          # TODO: investigate and fix properly
-          "-march=westmere"
-        ]
-        ++ lib.optionals stdenv.cc.isClang [
-          "-Wno-elaborated-enum-base"
-          # 5.15.17: need to silence these two warnings
-          # https://trac.macports.org/ticket/70850
-          "-Wno-enum-constexpr-conversion"
-          "-Wno-unused-but-set-variable"
-          # Clang 19
-          "-Wno-error=missing-template-arg-list-after-template-kw"
-        ]
-      );
-    }
-    // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-      NIX_CFLAGS_LINK = "-Wl,--no-warn-search-mismatch";
-      "NIX_CFLAGS_LINK_${buildPackages.stdenv.cc.suffixSalt}" = "-Wl,--no-warn-search-mismatch";
+      NIX_CFLAGS_COMPILE = cflagsForPlatform stdenv;
+      NIX_CFLAGS_COMPILE_FOR_BUILD = cflagsForPlatform stdenvForBuildPlatform;
     };
 
     preConfigure = ''
       export NINJAFLAGS=-j$NIX_BUILD_CORES
-
-      if [ -d "$PWD/tools/qmake" ]; then
-          QMAKEPATH="$PWD/tools/qmake''${QMAKEPATH:+:}$QMAKEPATH"
-      fi
-    ''
-    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-      export QMAKE_CC=$CC
-      export QMAKE_CXX=$CXX
-      export QMAKE_LINK=$CXX
-      export QMAKE_AR=$AR
     '';
 
     qmakeFlags = [
       "--"
+      "-feature-webengine-system-gn"
       "-webengine-icu"
     ]
-    ++ lib.optional (
-      pipewireSupport && stdenv.buildPlatform == stdenv.hostPlatform
-    ) "-webengine-webrtc-pipewire"
+    # webengine-embedded-build disables WebRTC, "Printing and PDF" and breaks PyQtWebEngine build.
+    # It is automatically switched on for cross compilation. We probably always want it disabled.
+    ++ lib.optional stdenv.hostPlatform.isLinux "-no-webengine-embedded-build"
     ++ lib.optional (ffmpeg_7 != null) "-webengine-ffmpeg"
+    ++ lib.optional (pipewireSupport && !isCrossBuild) "-webengine-webrtc-pipewire"
     ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
 
     propagatedBuildInputs = [
@@ -430,7 +455,7 @@ qtModule (
       libxkbfile
 
     ]
-    ++ lib.optionals pipewireSupport [
+    ++ lib.optionals (pipewireSupport && !isCrossBuild) [
       # Pipewire
       pipewire
     ]
@@ -440,28 +465,18 @@ qtModule (
       cctools.libtool
 
       cups
-
-      # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
-      # to get some information about the host platform.
-      (writeScriptBin "sw_vers" ''
-        #!${stdenv.shell}
-
-        while [ $# -gt 0 ]; do
-          case "$1" in
-            -buildVersion) echo "17E199";;
-          *) break ;;
-
-          esac
-          shift
-        done
-      '')
     ];
 
+    # to get progress output in `nix-build` and `nix build -L`
+    preBuild = ''
+      export TERM=dumb
+    '';
+
     dontUseNinjaBuild = true;
     dontUseNinjaInstall = true;
 
     postInstall =
-      lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+      lib.optionalString isCrossBuild ''
         mkdir -p $out/libexec
       ''
       + lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -542,18 +557,7 @@ qtModule (
     };
 
   }
-  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+  // lib.optionalAttrs isCrossBuild {
     configurePlatforms = [ ];
-    # to get progress output in `nix-build` and `nix build -L`
-    preBuild = ''
-      export TERM=dumb
-    '';
-    depsBuildBuild = [
-      pkgsBuildBuild.stdenv
-      zlib
-      nss
-      nspr
-    ];
-
   }
 )
