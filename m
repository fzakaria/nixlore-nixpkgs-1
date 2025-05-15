From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {faust2,faustlive,faust2*}: move to pkgs/by-name
Date: Thu, 15 May 2025 14:49:59 +0000
Message-ID: <407376.patch.bc6e5a4677c2@nixpkgs.nixlore.dev>
In-Reply-To: <407376@nixpkgs.nixlore.dev>
References: <407376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407376/commits/bc6e5a4677c29b687632ac12cba9cff34de1a3a3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2.nix      | 289 ------------------
 pkgs/applications/audio/faust/faust2alqt.nix  |  42 ---
 pkgs/applications/audio/faust/faust2alsa.nix  |  30 --
 .../applications/audio/faust/faust2csound.nix |  21 --
 .../audio/faust/faust2firefox.nix             |  15 -
 pkgs/applications/audio/faust/faust2jack.nix  |  34 ---
 .../audio/faust/faust2jackrust.nix            |  26 --
 pkgs/applications/audio/faust/faust2jaqt.nix  |  58 ----
 .../applications/audio/faust/faust2ladspa.nix |  16 -
 pkgs/applications/audio/faust/faust2lv2.nix   |  28 --
 pkgs/applications/audio/faust/faust2sc.nix    |  42 ---
 pkgs/applications/audio/faust/faustlive.nix   | 100 ------
 pkgs/by-name/fa/faust2/package.nix            | 287 +++++++++++++++++
 pkgs/by-name/fa/faust2alqt/package.nix        |  42 +++
 pkgs/by-name/fa/faust2alsa/package.nix        |  30 ++
 pkgs/by-name/fa/faust2csound/package.nix      |  21 ++
 pkgs/by-name/fa/faust2firefox/package.nix     |  15 +
 pkgs/by-name/fa/faust2jack/package.nix        |  34 +++
 pkgs/by-name/fa/faust2jackrust/package.nix    |  26 ++
 pkgs/by-name/fa/faust2jaqt/package.nix        |  58 ++++
 pkgs/by-name/fa/faust2ladspa/package.nix      |  16 +
 pkgs/by-name/fa/faust2lv2/package.nix         |  28 ++
 pkgs/by-name/fa/faust2sc/package.nix          |  42 +++
 pkgs/by-name/fa/faustlive/package.nix         | 100 ++++++
 pkgs/top-level/all-packages.nix               |  26 +-
 25 files changed, 700 insertions(+), 726 deletions(-)
 delete mode 100644 pkgs/applications/audio/faust/faust2.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2alqt.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2alsa.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2csound.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2firefox.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2jack.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2jackrust.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2jaqt.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2ladspa.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2lv2.nix
 delete mode 100644 pkgs/applications/audio/faust/faust2sc.nix
 delete mode 100644 pkgs/applications/audio/faust/faustlive.nix
 create mode 100644 pkgs/by-name/fa/faust2/package.nix
 create mode 100644 pkgs/by-name/fa/faust2alqt/package.nix
 create mode 100644 pkgs/by-name/fa/faust2alsa/package.nix
 create mode 100644 pkgs/by-name/fa/faust2csound/package.nix
 create mode 100644 pkgs/by-name/fa/faust2firefox/package.nix
 create mode 100644 pkgs/by-name/fa/faust2jack/package.nix
 create mode 100644 pkgs/by-name/fa/faust2jackrust/package.nix
 create mode 100644 pkgs/by-name/fa/faust2jaqt/package.nix
 create mode 100644 pkgs/by-name/fa/faust2ladspa/package.nix
 create mode 100644 pkgs/by-name/fa/faust2lv2/package.nix
 create mode 100644 pkgs/by-name/fa/faust2sc/package.nix
 create mode 100644 pkgs/by-name/fa/faustlive/package.nix

diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
deleted file mode 100644
index 9304f4536e19..000000000000
--- a/pkgs/applications/audio/faust/faust2.nix
+++ /dev/null
@@ -1,289 +0,0 @@
-{
-  lib,
-  stdenv,
-  coreutils,
-  fetchFromGitHub,
-  makeWrapper,
-  pkg-config,
-  cmake,
-  llvm_18, # does not build with 19+ due to API changes
-  emscripten,
-  openssl,
-  libsndfile,
-  libmicrohttpd,
-  gnutls,
-  libtasn1,
-  libxml2,
-  p11-kit,
-  vim,
-  which,
-  ncurses,
-  fetchpatch,
-}:
-
-with lib.strings;
-
-let
-
-  version = "2.79.3";
-
-  src = fetchFromGitHub {
-    owner = "grame-cncm";
-    repo = "faust";
-    rev = version;
-    hash = "sha256-Rn+Cjpk4vttxARrkDSnpKdBdSRtgElsit8zu1BA8Jd4=";
-    fetchSubmodules = true;
-  };
-
-  meta = with lib; {
-    homepage = "https://faust.grame.fr/";
-    downloadPage = "https://github.com/grame-cncm/faust/";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      magnetophon
-      pmahoney
-    ];
-  };
-
-  faust =
-    let
-      ncurses_static = ncurses.override { enableStatic = true; };
-    in
-    stdenv.mkDerivation {
-
-      pname = "faust";
-      inherit version;
-
-      inherit src;
-
-      nativeBuildInputs = [
-        makeWrapper
-        pkg-config
-        cmake
-        vim
-        which
-      ];
-      buildInputs = [
-        llvm_18
-        emscripten
-        openssl
-        libsndfile
-        libmicrohttpd
-        gnutls
-        libtasn1
-        p11-kit
-        ncurses_static
-        libxml2
-      ];
-
-      passthru = { inherit wrap wrapWithBuildEnv faust2ApplBase; };
-
-      preConfigure = ''
-        # include llvm-config in path
-        export PATH="${lib.getDev llvm_18}/bin:$PATH"
-        cd build
-        substituteInPlace Make.llvm.static \
-          --replace 'mkdir -p $@ && cd $@ && ar -x ../../$<' 'mkdir -p $@ && cd $@ && ar -x ../source/build/lib/libfaust.a && cd ../source/build/'
-        substituteInPlace Make.llvm.static \
-          --replace 'rm -rf $(TMP)' ' ' \
-          --replace-fail "ar" "${stdenv.cc.targetPrefix}ar"
-        sed -i 's@LIBNCURSES_PATH ?= .*@LIBNCURSES_PATH ?= ${ncurses_static}/lib/libncurses.a@'  Make.llvm.static
-        cd ..
-        shopt -s globstar
-        for f in **/Makefile **/Makefile.library **/CMakeLists.txt build/Make.llvm.static embedded/faustjava/faust2engine architecture/autodiff/autodiff.sh source/tools/faust2appls/* **/llvm.cmake tools/benchmark/faust2object; do
-          echo $f "llvm-config${lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "-native"}"
-          substituteInPlace $f \
-            --replace-quiet "llvm-config" "llvm-config${
-              lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "-native"
-            }"
-        done
-        shopt -u globstar
-        cd build
-      '';
-
-      cmakeFlags = [
-        "-C../backends/all.cmake"
-        "-C../targets/all.cmake"
-      ];
-
-      postInstall = ''
-        # syntax error when eval'd directly
-        pattern="faust2!(*@(atomsnippets|graph|graphviewer|md|plot|sig|sigviewer|svg))"
-        (shopt -s extglob; rm "$out"/bin/$pattern)
-      '';
-
-      postFixup = ''
-        # The 'faustoptflags' is 'source'd into other faust scripts and
-        # not used as an executable, so patch 'uname' usage directly
-        # rather than use makeWrapper.
-        substituteInPlace "$out"/bin/faustoptflags \
-          --replace uname "${coreutils}/bin/uname"
-
-        # wrapper for scripts that don't need faust.wrap*
-        for script in "$out"/bin/faust2*; do
-          wrapProgram "$script" \
-            --prefix PATH : "$out"/bin
-        done
-      '';
-
-      meta = meta // {
-        description = "A functional programming language for realtime audio signal processing";
-        longDescription = ''
-          FAUST (Functional Audio Stream) is a functional programming
-          language specifically designed for real-time signal processing
-          and synthesis. FAUST targets high-performance signal processing
-          applications and audio plug-ins for a variety of platforms and
-          standards.
-          The Faust compiler translates DSP specifications into very
-          efficient C++ code. Thanks to the notion of architecture,
-          FAUST programs can be easily deployed on a large variety of
-          audio platforms and plugin formats (jack, alsa, ladspa, maxmsp,
-          puredata, csound, supercollider, pure, vst, coreaudio) without
-          any change to the FAUST code.
-
-          This package has just the compiler, libraries, and headers.
-          Install faust2* for specific faust2appl scripts.
-        '';
-      };
-
-    };
-
-  # Default values for faust2appl.
-  faust2ApplBase =
-    {
-      baseName,
-      dir ? "tools/faust2appls",
-      scripts ? [ baseName ],
-      ...
-    }@args:
-
-    args
-    // {
-      name = "${baseName}-${version}";
-
-      inherit src;
-
-      dontBuild = true;
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p "$out/bin"
-        for script in ${concatStringsSep " " scripts}; do
-          cp "${dir}/$script" "$out/bin/"
-        done
-
-        runHook postInstall
-      '';
-
-      postInstall = ''
-        # For the faust2appl script, change 'faustpath' and
-        # 'faustoptflags' to absolute paths.
-        for script in "$out"/bin/*; do
-          substituteInPlace "$script" \
-            --replace " error " "echo"
-        done
-      '';
-
-      meta = meta // {
-        description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
-      };
-    };
-
-  # Some 'faust2appl' scripts, such as faust2alsa, run faust to
-  # generate cpp code, then invoke the c++ compiler to build the code.
-  # This builder wraps these scripts in parts of the stdenv such that
-  # when the scripts are called outside any nix build, they behave as
-  # if they were running inside a nix build in terms of compilers and
-  # paths being configured (e.g. rpath is set so that compiled
-  # binaries link to the libs inside the nix store)
-  #
-  # The function takes two main args: the appl name (e.g.
-  # 'faust2alsa') and an optional list of propagatedBuildInputs. It
-  # returns a derivation that contains only the bin/${appl} script,
-  # wrapped up so that it will run as if it was inside a nix build
-  # with those build inputs.
-  #
-  # The build input 'faust' is automatically added to the
-  # propagatedBuildInputs.
-  wrapWithBuildEnv =
-    {
-      baseName,
-      propagatedBuildInputs ? [ ],
-      ...
-    }@args:
-
-    stdenv.mkDerivation (
-      (faust2ApplBase args)
-      // {
-
-        nativeBuildInputs = [
-          pkg-config
-          makeWrapper
-        ];
-
-        propagatedBuildInputs = [ faust ] ++ propagatedBuildInputs;
-
-        libPath = lib.makeLibraryPath propagatedBuildInputs;
-
-        postFixup = ''
-
-          # export parts of the build environment
-          for script in "$out"/bin/*; do
-            # e.g. NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu
-            nix_cc_wrapper_target_host="$(printenv | grep ^NIX_CC_WRAPPER_TARGET_HOST | sed 's/=.*//')"
-
-            # e.g. NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu
-            nix_bintools_wrapper_target_host="$(printenv | grep ^NIX_BINTOOLS_WRAPPER_TARGET_HOST | sed 's/=.*//')"
-
-            wrapProgram "$script" \
-              --set FAUSTLDDIR "${faust}/lib" \
-              --set FAUSTLIB "${faust}/share/faust" \
-              --set FAUSTINC "${faust}/include/faust" \
-              --set FAUSTARCH "${faust}/share/faust" \
-              --prefix PATH : "$PATH" \
-              --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH" \
-              --set NIX_CFLAGS_COMPILE "$NIX_CFLAGS_COMPILE" \
-              --set NIX_LDFLAGS "$NIX_LDFLAGS -lpthread" \
-              --set "$nix_cc_wrapper_target_host" "''${!nix_cc_wrapper_target_host}" \
-              --set "$nix_bintools_wrapper_target_host" "''${!nix_bintools_wrapper_target_host}" \
-              --prefix LIBRARY_PATH "$libPath"
-          done
-        '';
-      }
-    );
-
-  # Builder for 'faust2appl' scripts, such as faust2firefox that
-  # simply need to be wrapped with some dependencies on PATH.
-  #
-  # The build input 'faust' is automatically added to the PATH.
-  wrap =
-    {
-      baseName,
-      runtimeInputs ? [ ],
-      ...
-    }@args:
-
-    let
-
-      runtimePath = concatStringsSep ":" (map (p: "${p}/bin") ([ faust ] ++ runtimeInputs));
-
-    in
-    stdenv.mkDerivation (
-      (faust2ApplBase args)
-      // {
-
-        nativeBuildInputs = [ makeWrapper ];
-
-        postFixup = ''
-          for script in "$out"/bin/*; do
-            wrapProgram "$script" --prefix PATH : "${runtimePath}"
-          done
-        '';
-
-      }
-    );
-
-in
-faust
diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
deleted file mode 100644
index 66d394e9d740..000000000000
--- a/pkgs/applications/audio/faust/faust2alqt.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  faust,
-  alsa-lib,
-  qtbase,
-  writeText,
-  buildPackages,
-}:
-let
-  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
-  wrapBinary = writeText "wrapBinary" ''
-    source ${buildPackages.makeWrapper}/nix-support/setup-hook
-    for p in $FILES; do
-      workpath=$PWD
-      cd -- "$(dirname "$p")"
-      binary=$(basename --suffix=.dsp "$p")
-      rm -f .$binary-wrapped
-      wrapProgram $binary --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
-      sed -i $binary -e 's@exec@cd "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")" \&\& exec@g'
-      cd $workpath
-    done
-  '';
-in
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2alqt";
-
-  propagatedBuildInputs = [
-    alsa-lib
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    for script in "$out"/bin/*; do
-      # append the wrapping code to the compilation script
-      cat ${wrapBinary} >> $script
-      # prevent the qmake error when running the script
-      sed -i "/QMAKE=/c\ QMAKE="${qtbase.dev}/bin/qmake"" $script
-    done
-  '';
-}
diff --git a/pkgs/applications/audio/faust/faust2alsa.nix b/pkgs/applications/audio/faust/faust2alsa.nix
deleted file mode 100644
index b14d65fcd119..000000000000
--- a/pkgs/applications/audio/faust/faust2alsa.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  faust,
-  alsa-lib,
-  atk,
-  cairo,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk2,
-  pango,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2alsa";
-
-  propagatedBuildInputs = [
-    alsa-lib
-    atk
-    cairo
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk2
-    pango
-  ];
-
-}
diff --git a/pkgs/applications/audio/faust/faust2csound.nix b/pkgs/applications/audio/faust/faust2csound.nix
deleted file mode 100644
index 9b921eb88af2..000000000000
--- a/pkgs/applications/audio/faust/faust2csound.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  faust,
-  csound,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2csound";
-
-  propagatedBuildInputs = [
-    csound
-  ];
-
-  # faust2csound generated .cpp files have
-  #   #include "csdl.h"
-  # but that file is in the csound/ subdirectory
-  preFixup = ''
-    NIX_CFLAGS_COMPILE="$(printf '%s' "$NIX_CFLAGS_COMPILE" | sed 's%${csound}/include%${csound}/include/csound%')"
-  '';
-
-}
diff --git a/pkgs/applications/audio/faust/faust2firefox.nix b/pkgs/applications/audio/faust/faust2firefox.nix
deleted file mode 100644
index cda50b929629..000000000000
--- a/pkgs/applications/audio/faust/faust2firefox.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  faust,
-  xdg-utils,
-}:
-
-# This just runs faust2svg, then attempts to open a browser using
-# 'xdg-open'.
-
-faust.wrap {
-
-  baseName = "faust2firefox";
-
-  runtimeInputs = [ xdg-utils ];
-
-}
diff --git a/pkgs/applications/audio/faust/faust2jack.nix b/pkgs/applications/audio/faust/faust2jack.nix
deleted file mode 100644
index 01596d27ac84..000000000000
--- a/pkgs/applications/audio/faust/faust2jack.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  bash,
-  faust,
-  gtk2,
-  jack2,
-  alsa-lib,
-  opencv,
-  libsndfile,
-  which,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2jack";
-
-  scripts = [
-    "faust2jack"
-    "faust2jackconsole"
-  ];
-
-  buildInputs = [
-    bash # required for some scripts
-  ];
-
-  propagatedBuildInputs = [
-    gtk2
-    jack2
-    alsa-lib
-    opencv
-    libsndfile
-    which
-  ];
-
-}
diff --git a/pkgs/applications/audio/faust/faust2jackrust.nix b/pkgs/applications/audio/faust/faust2jackrust.nix
deleted file mode 100644
index a14e12e63916..000000000000
--- a/pkgs/applications/audio/faust/faust2jackrust.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  faust,
-  libjack2,
-  cargo,
-  binutils,
-  gcc,
-  gnumake,
-  openssl,
-  pkg-config,
-
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2jackrust";
-
-  propagatedBuildInputs = [
-    libjack2
-    cargo
-    binutils
-    gcc
-    gnumake
-    openssl
-    pkg-config
-  ];
-}
diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
deleted file mode 100644
index 5429d1bfb45a..000000000000
--- a/pkgs/applications/audio/faust/faust2jaqt.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  bash,
-  faust,
-  jack2,
-  qtbase,
-  libsndfile,
-  alsa-lib,
-  writeText,
-  buildPackages,
-  which,
-}:
-let
-  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
-  wrapBinary = writeText "wrapBinary" ''
-    source ${buildPackages.makeWrapper}/nix-support/setup-hook
-    for p in $FILES; do
-      workpath=$PWD
-      cd -- "$(dirname "$p")"
-      binary=$(basename --suffix=.dsp "$p")
-      rm -f .$binary-wrapped
-      wrapProgram $binary --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
-      sed -i $binary -e 's@exec@cd "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")" \&\& exec@g'
-      cd $workpath
-    done
-  '';
-in
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2jaqt";
-
-  scripts = [
-    "faust2jaqt"
-    "faust2jackserver"
-  ];
-
-  buildInputs = [
-    bash
-  ];
-
-  propagatedBuildInputs = [
-    jack2
-    qtbase
-    libsndfile
-    alsa-lib
-    which
-  ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    for script in "$out"/bin/*; do
-      # append the wrapping code to the compilation script
-      cat ${wrapBinary} >> $script
-      # prevent the qmake error when running the script
-      sed -i "/QMAKE=/c\ QMAKE="${qtbase.dev}/bin/qmake"" $script
-    done
-  '';
-}
diff --git a/pkgs/applications/audio/faust/faust2ladspa.nix b/pkgs/applications/audio/faust/faust2ladspa.nix
deleted file mode 100644
index 13545980b7ca..000000000000
--- a/pkgs/applications/audio/faust/faust2ladspa.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  boost,
-  faust,
-  ladspaH,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2ladspa";
-
-  propagatedBuildInputs = [
-    boost
-    ladspaH
-  ];
-
-}
diff --git a/pkgs/applications/audio/faust/faust2lv2.nix b/pkgs/applications/audio/faust/faust2lv2.nix
deleted file mode 100644
index 4a310440ad8a..000000000000
--- a/pkgs/applications/audio/faust/faust2lv2.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  bash,
-  boost,
-  faust,
-  lv2,
-  qtbase,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2lv2";
-
-  buildInputs = [
-    bash
-  ];
-
-  propagatedBuildInputs = [
-    boost
-    lv2
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    sed -i "/QMAKE=/c\ QMAKE="${qtbase.dev}/bin/qmake"" "$out"/bin/faust2lv2;
-  '';
-}
diff --git a/pkgs/applications/audio/faust/faust2sc.nix b/pkgs/applications/audio/faust/faust2sc.nix
deleted file mode 100644
index 52690b19d5c4..000000000000
--- a/pkgs/applications/audio/faust/faust2sc.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  faust,
-  baseName ? "faust2sc",
-  supercollider,
-  makeWrapper,
-  python3,
-  stdenv,
-}@args:
-let
-  faustDefaults = faust.faust2ApplBase (
-    args
-    // {
-      baseName = "${baseName}.py";
-    }
-  );
-in
-stdenv.mkDerivation (
-  faustDefaults
-  // {
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    propagatedBuildInputs = [
-      python3
-      faust
-      supercollider
-    ];
-
-    postInstall = ''
-      mv "$out/bin/${baseName}.py" "$out"/bin/${baseName}
-    '';
-
-    postFixup = ''
-      wrapProgram "$out"/bin/${baseName} \
-        --append-flags "--import-dir ${faust}/share/faust" \
-        --append-flags "--architecture-dir ${faust}/share/faust" \
-        --append-flags "--architecture-dir ${faust}/include" \
-        --append-flags "-p ${supercollider}" \
-        --prefix PATH : "$PATH"
-    '';
-  }
-)
diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
deleted file mode 100644
index d7830565fcc8..000000000000
--- a/pkgs/applications/audio/faust/faustlive.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  which,
-  alsa-lib,
-  curl,
-  faust,
-  flac,
-  gnutls,
-  libjack2,
-  libmicrohttpd,
-  libmpg123,
-  libogg,
-  libopus,
-  libsndfile,
-  libtasn1,
-  libvorbis,
-  libxcb,
-  llvm,
-  p11-kit,
-  qrencode,
-  qt5,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "faustlive";
-  version = "2.5.17";
-  src = fetchFromGitHub {
-    owner = "grame-cncm";
-    repo = "faustlive";
-    rev = version;
-    hash = "sha256-RqtdDkP63l/30sL5PDocvpar5TI4LdKfeeliSNeOHog=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # move mutex initialization outside assert call
-    # https://github.com/grame-cncm/faustlive/pull/59
-    (fetchpatch {
-      name = "initalize-mutexes.patch";
-      url = "https://github.com/grame-cncm/faustlive/commit/fdd46b12202def9731b9ed2f6363287af16be892.patch";
-      hash = "sha256-yH95Y4Jbqgs8siE9rtutmu5C2sNZwQMJzCgDYqNBDj4=";
-    })
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    faust
-    llvm
-    pkg-config
-    qt5.wrapQtAppsHook
-    which
-  ];
-
-  buildInputs = [
-    alsa-lib
-    curl
-    faust
-    flac
-    gnutls
-    libjack2
-    libmicrohttpd
-    libmpg123
-    libogg
-    libopus
-    libsndfile
-    libtasn1
-    libvorbis
-    libxcb
-    llvm
-    p11-kit
-    qrencode
-    qt5.qtbase
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
-  ];
-
-  postPatch = "cd Build";
-
-  meta = with lib; {
-    description = "Standalone just-in-time Faust compiler";
-    mainProgram = "FaustLive";
-    longDescription = ''
-      FaustLive is a standalone just-in-time Faust compiler. It tries to bring
-      together the convenience of a standalone interpreted language with the
-      efficiency of a compiled language. It's ideal for fast prototyping.
-    '';
-    homepage = "https://faust.grame.fr/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ magnetophon ];
-  };
-}
diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
new file mode 100644
index 000000000000..d8b9aefceee0
--- /dev/null
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -0,0 +1,287 @@
+{
+  lib,
+  stdenv,
+  coreutils,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  cmake,
+  llvm_18, # does not build with 19+ due to API changes
+  emscripten,
+  openssl,
+  libsndfile,
+  libmicrohttpd,
+  gnutls,
+  libtasn1,
+  libxml2,
+  p11-kit,
+  vim,
+  which,
+  ncurses,
+  fetchpatch,
+}:
+
+let
+
+  version = "2.79.3";
+
+  src = fetchFromGitHub {
+    owner = "grame-cncm";
+    repo = "faust";
+    rev = version;
+    hash = "sha256-Rn+Cjpk4vttxARrkDSnpKdBdSRtgElsit8zu1BA8Jd4=";
+    fetchSubmodules = true;
+  };
+
+  meta = with lib; {
+    homepage = "https://faust.grame.fr/";
+    downloadPage = "https://github.com/grame-cncm/faust/";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      magnetophon
+      pmahoney
+    ];
+  };
+
+  faust =
+    let
+      ncurses_static = ncurses.override { enableStatic = true; };
+    in
+    stdenv.mkDerivation {
+
+      pname = "faust";
+      inherit version;
+
+      inherit src;
+
+      nativeBuildInputs = [
+        makeWrapper
+        pkg-config
+        cmake
+        vim
+        which
+      ];
+      buildInputs = [
+        llvm_18
+        emscripten
+        openssl
+        libsndfile
+        libmicrohttpd
+        gnutls
+        libtasn1
+        p11-kit
+        ncurses_static
+        libxml2
+      ];
+
+      passthru = { inherit wrap wrapWithBuildEnv faust2ApplBase; };
+
+      preConfigure = ''
+        # include llvm-config in path
+        export PATH="${lib.getDev llvm_18}/bin:$PATH"
+        cd build
+        substituteInPlace Make.llvm.static \
+          --replace 'mkdir -p $@ && cd $@ && ar -x ../../$<' 'mkdir -p $@ && cd $@ && ar -x ../source/build/lib/libfaust.a && cd ../source/build/'
+        substituteInPlace Make.llvm.static \
+          --replace 'rm -rf $(TMP)' ' ' \
+          --replace-fail "ar" "${stdenv.cc.targetPrefix}ar"
+        sed -i 's@LIBNCURSES_PATH ?= .*@LIBNCURSES_PATH ?= ${ncurses_static}/lib/libncurses.a@'  Make.llvm.static
+        cd ..
+        shopt -s globstar
+        for f in **/Makefile **/Makefile.library **/CMakeLists.txt build/Make.llvm.static embedded/faustjava/faust2engine architecture/autodiff/autodiff.sh source/tools/faust2appls/* **/llvm.cmake tools/benchmark/faust2object; do
+          echo $f "llvm-config${lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "-native"}"
+          substituteInPlace $f \
+            --replace-quiet "llvm-config" "llvm-config${
+              lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "-native"
+            }"
+        done
+        shopt -u globstar
+        cd build
+      '';
+
+      cmakeFlags = [
+        "-C../backends/all.cmake"
+        "-C../targets/all.cmake"
+      ];
+
+      postInstall = ''
+        # syntax error when eval'd directly
+        pattern="faust2!(*@(atomsnippets|graph|graphviewer|md|plot|sig|sigviewer|svg))"
+        (shopt -s extglob; rm "$out"/bin/$pattern)
+      '';
+
+      postFixup = ''
+        # The 'faustoptflags' is 'source'd into other faust scripts and
+        # not used as an executable, so patch 'uname' usage directly
+        # rather than use makeWrapper.
+        substituteInPlace "$out"/bin/faustoptflags \
+          --replace uname "${coreutils}/bin/uname"
+
+        # wrapper for scripts that don't need faust.wrap*
+        for script in "$out"/bin/faust2*; do
+          wrapProgram "$script" \
+            --prefix PATH : "$out"/bin
+        done
+      '';
+
+      meta = meta // {
+        description = "A functional programming language for realtime audio signal processing";
+        longDescription = ''
+          FAUST (Functional Audio Stream) is a functional programming
+          language specifically designed for real-time signal processing
+          and synthesis. FAUST targets high-performance signal processing
+          applications and audio plug-ins for a variety of platforms and
+          standards.
+          The Faust compiler translates DSP specifications into very
+          efficient C++ code. Thanks to the notion of architecture,
+          FAUST programs can be easily deployed on a large variety of
+          audio platforms and plugin formats (jack, alsa, ladspa, maxmsp,
+          puredata, csound, supercollider, pure, vst, coreaudio) without
+          any change to the FAUST code.
+
+          This package has just the compiler, libraries, and headers.
+          Install faust2* for specific faust2appl scripts.
+        '';
+      };
+
+    };
+
+  # Default values for faust2appl.
+  faust2ApplBase =
+    {
+      baseName,
+      dir ? "tools/faust2appls",
+      scripts ? [ baseName ],
+      ...
+    }@args:
+
+    args
+    // {
+      name = "${baseName}-${version}";
+
+      inherit src;
+
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out/bin"
+        for script in ${lib.concatStringsSep " " scripts}; do
+          cp "${dir}/$script" "$out/bin/"
+        done
+
+        runHook postInstall
+      '';
+
+      postInstall = ''
+        # For the faust2appl script, change 'faustpath' and
+        # 'faustoptflags' to absolute paths.
+        for script in "$out"/bin/*; do
+          substituteInPlace "$script" \
+            --replace " error " "echo"
+        done
+      '';
+
+      meta = meta // {
+        description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
+      };
+    };
+
+  # Some 'faust2appl' scripts, such as faust2alsa, run faust to
+  # generate cpp code, then invoke the c++ compiler to build the code.
+  # This builder wraps these scripts in parts of the stdenv such that
+  # when the scripts are called outside any nix build, they behave as
+  # if they were running inside a nix build in terms of compilers and
+  # paths being configured (e.g. rpath is set so that compiled
+  # binaries link to the libs inside the nix store)
+  #
+  # The function takes two main args: the appl name (e.g.
+  # 'faust2alsa') and an optional list of propagatedBuildInputs. It
+  # returns a derivation that contains only the bin/${appl} script,
+  # wrapped up so that it will run as if it was inside a nix build
+  # with those build inputs.
+  #
+  # The build input 'faust' is automatically added to the
+  # propagatedBuildInputs.
+  wrapWithBuildEnv =
+    {
+      baseName,
+      propagatedBuildInputs ? [ ],
+      ...
+    }@args:
+
+    stdenv.mkDerivation (
+      (faust2ApplBase args)
+      // {
+
+        nativeBuildInputs = [
+          pkg-config
+          makeWrapper
+        ];
+
+        propagatedBuildInputs = [ faust ] ++ propagatedBuildInputs;
+
+        libPath = lib.makeLibraryPath propagatedBuildInputs;
+
+        postFixup = ''
+
+          # export parts of the build environment
+          for script in "$out"/bin/*; do
+            # e.g. NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu
+            nix_cc_wrapper_target_host="$(printenv | grep ^NIX_CC_WRAPPER_TARGET_HOST | sed 's/=.*//')"
+
+            # e.g. NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu
+            nix_bintools_wrapper_target_host="$(printenv | grep ^NIX_BINTOOLS_WRAPPER_TARGET_HOST | sed 's/=.*//')"
+
+            wrapProgram "$script" \
+              --set FAUSTLDDIR "${faust}/lib" \
+              --set FAUSTLIB "${faust}/share/faust" \
+              --set FAUSTINC "${faust}/include/faust" \
+              --set FAUSTARCH "${faust}/share/faust" \
+              --prefix PATH : "$PATH" \
+              --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH" \
+              --set NIX_CFLAGS_COMPILE "$NIX_CFLAGS_COMPILE" \
+              --set NIX_LDFLAGS "$NIX_LDFLAGS -lpthread" \
+              --set "$nix_cc_wrapper_target_host" "''${!nix_cc_wrapper_target_host}" \
+              --set "$nix_bintools_wrapper_target_host" "''${!nix_bintools_wrapper_target_host}" \
+              --prefix LIBRARY_PATH "$libPath"
+          done
+        '';
+      }
+    );
+
+  # Builder for 'faust2appl' scripts, such as faust2firefox that
+  # simply need to be wrapped with some dependencies on PATH.
+  #
+  # The build input 'faust' is automatically added to the PATH.
+  wrap =
+    {
+      baseName,
+      runtimeInputs ? [ ],
+      ...
+    }@args:
+
+    let
+
+      runtimePath = lib.concatStringsSep ":" (map (p: "${p}/bin") ([ faust ] ++ runtimeInputs));
+
+    in
+    stdenv.mkDerivation (
+      (faust2ApplBase args)
+      // {
+
+        nativeBuildInputs = [ makeWrapper ];
+
+        postFixup = ''
+          for script in "$out"/bin/*; do
+            wrapProgram "$script" --prefix PATH : "${runtimePath}"
+          done
+        '';
+
+      }
+    );
+
+in
+faust
diff --git a/pkgs/by-name/fa/faust2alqt/package.nix b/pkgs/by-name/fa/faust2alqt/package.nix
new file mode 100644
index 000000000000..9f15d92840c5
--- /dev/null
+++ b/pkgs/by-name/fa/faust2alqt/package.nix
@@ -0,0 +1,42 @@
+{
+  faust,
+  alsa-lib,
+  qt5,
+  writeText,
+  buildPackages,
+}:
+let
+  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
+  wrapBinary = writeText "wrapBinary" ''
+    source ${buildPackages.makeWrapper}/nix-support/setup-hook
+    for p in $FILES; do
+      workpath=$PWD
+      cd -- "$(dirname "$p")"
+      binary=$(basename --suffix=.dsp "$p")
+      rm -f .$binary-wrapped
+      wrapProgram $binary --set QT_PLUGIN_PATH "${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}"
+      sed -i $binary -e 's@exec@cd "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")" \&\& exec@g'
+      cd $workpath
+    done
+  '';
+in
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2alqt";
+
+  propagatedBuildInputs = [
+    alsa-lib
+    qt5.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    for script in "$out"/bin/*; do
+      # append the wrapping code to the compilation script
+      cat ${wrapBinary} >> $script
+      # prevent the qmake error when running the script
+      sed -i "/QMAKE=/c\ QMAKE="${qt5.qtbase.dev}/bin/qmake"" $script
+    done
+  '';
+}
diff --git a/pkgs/by-name/fa/faust2alsa/package.nix b/pkgs/by-name/fa/faust2alsa/package.nix
new file mode 100644
index 000000000000..b14d65fcd119
--- /dev/null
+++ b/pkgs/by-name/fa/faust2alsa/package.nix
@@ -0,0 +1,30 @@
+{
+  faust,
+  alsa-lib,
+  atk,
+  cairo,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk2,
+  pango,
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2alsa";
+
+  propagatedBuildInputs = [
+    alsa-lib
+    atk
+    cairo
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk2
+    pango
+  ];
+
+}
diff --git a/pkgs/by-name/fa/faust2csound/package.nix b/pkgs/by-name/fa/faust2csound/package.nix
new file mode 100644
index 000000000000..9b921eb88af2
--- /dev/null
+++ b/pkgs/by-name/fa/faust2csound/package.nix
@@ -0,0 +1,21 @@
+{
+  faust,
+  csound,
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2csound";
+
+  propagatedBuildInputs = [
+    csound
+  ];
+
+  # faust2csound generated .cpp files have
+  #   #include "csdl.h"
+  # but that file is in the csound/ subdirectory
+  preFixup = ''
+    NIX_CFLAGS_COMPILE="$(printf '%s' "$NIX_CFLAGS_COMPILE" | sed 's%${csound}/include%${csound}/include/csound%')"
+  '';
+
+}
diff --git a/pkgs/by-name/fa/faust2firefox/package.nix b/pkgs/by-name/fa/faust2firefox/package.nix
new file mode 100644
index 000000000000..cda50b929629
--- /dev/null
+++ b/pkgs/by-name/fa/faust2firefox/package.nix
@@ -0,0 +1,15 @@
+{
+  faust,
+  xdg-utils,
+}:
+
+# This just runs faust2svg, then attempts to open a browser using
+# 'xdg-open'.
+
+faust.wrap {
+
+  baseName = "faust2firefox";
+
+  runtimeInputs = [ xdg-utils ];
+
+}
diff --git a/pkgs/by-name/fa/faust2jack/package.nix b/pkgs/by-name/fa/faust2jack/package.nix
new file mode 100644
index 000000000000..01596d27ac84
--- /dev/null
+++ b/pkgs/by-name/fa/faust2jack/package.nix
@@ -0,0 +1,34 @@
+{
+  bash,
+  faust,
+  gtk2,
+  jack2,
+  alsa-lib,
+  opencv,
+  libsndfile,
+  which,
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2jack";
+
+  scripts = [
+    "faust2jack"
+    "faust2jackconsole"
+  ];
+
+  buildInputs = [
+    bash # required for some scripts
+  ];
+
+  propagatedBuildInputs = [
+    gtk2
+    jack2
+    alsa-lib
+    opencv
+    libsndfile
+    which
+  ];
+
+}
diff --git a/pkgs/by-name/fa/faust2jackrust/package.nix b/pkgs/by-name/fa/faust2jackrust/package.nix
new file mode 100644
index 000000000000..a14e12e63916
--- /dev/null
+++ b/pkgs/by-name/fa/faust2jackrust/package.nix
@@ -0,0 +1,26 @@
+{
+  faust,
+  libjack2,
+  cargo,
+  binutils,
+  gcc,
+  gnumake,
+  openssl,
+  pkg-config,
+
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2jackrust";
+
+  propagatedBuildInputs = [
+    libjack2
+    cargo
+    binutils
+    gcc
+    gnumake
+    openssl
+    pkg-config
+  ];
+}
diff --git a/pkgs/by-name/fa/faust2jaqt/package.nix b/pkgs/by-name/fa/faust2jaqt/package.nix
new file mode 100644
index 000000000000..cfdfe66cc2fa
--- /dev/null
+++ b/pkgs/by-name/fa/faust2jaqt/package.nix
@@ -0,0 +1,58 @@
+{
+  bash,
+  faust,
+  jack2,
+  qt5,
+  libsndfile,
+  alsa-lib,
+  writeText,
+  buildPackages,
+  which,
+}:
+let
+  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
+  wrapBinary = writeText "wrapBinary" ''
+    source ${buildPackages.makeWrapper}/nix-support/setup-hook
+    for p in $FILES; do
+      workpath=$PWD
+      cd -- "$(dirname "$p")"
+      binary=$(basename --suffix=.dsp "$p")
+      rm -f .$binary-wrapped
+      wrapProgram $binary --set QT_PLUGIN_PATH "${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}"
+      sed -i $binary -e 's@exec@cd "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")" \&\& exec@g'
+      cd $workpath
+    done
+  '';
+in
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2jaqt";
+
+  scripts = [
+    "faust2jaqt"
+    "faust2jackserver"
+  ];
+
+  buildInputs = [
+    bash
+  ];
+
+  propagatedBuildInputs = [
+    jack2
+    qt5.qtbase
+    libsndfile
+    alsa-lib
+    which
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    for script in "$out"/bin/*; do
+      # append the wrapping code to the compilation script
+      cat ${wrapBinary} >> $script
+      # prevent the qmake error when running the script
+      sed -i "/QMAKE=/c\ QMAKE="${qt5.qtbase.dev}/bin/qmake"" $script
+    done
+  '';
+}
diff --git a/pkgs/by-name/fa/faust2ladspa/package.nix b/pkgs/by-name/fa/faust2ladspa/package.nix
new file mode 100644
index 000000000000..13545980b7ca
--- /dev/null
+++ b/pkgs/by-name/fa/faust2ladspa/package.nix
@@ -0,0 +1,16 @@
+{
+  boost,
+  faust,
+  ladspaH,
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2ladspa";
+
+  propagatedBuildInputs = [
+    boost
+    ladspaH
+  ];
+
+}
diff --git a/pkgs/by-name/fa/faust2lv2/package.nix b/pkgs/by-name/fa/faust2lv2/package.nix
new file mode 100644
index 000000000000..964412540822
--- /dev/null
+++ b/pkgs/by-name/fa/faust2lv2/package.nix
@@ -0,0 +1,28 @@
+{
+  bash,
+  boost,
+  faust,
+  lv2,
+  qt5,
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2lv2";
+
+  buildInputs = [
+    bash
+  ];
+
+  propagatedBuildInputs = [
+    boost
+    lv2
+    qt5.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    sed -i "/QMAKE=/c\ QMAKE="${qt5.qtbase.dev}/bin/qmake"" "$out"/bin/faust2lv2;
+  '';
+}
diff --git a/pkgs/by-name/fa/faust2sc/package.nix b/pkgs/by-name/fa/faust2sc/package.nix
new file mode 100644
index 000000000000..52690b19d5c4
--- /dev/null
+++ b/pkgs/by-name/fa/faust2sc/package.nix
@@ -0,0 +1,42 @@
+{
+  faust,
+  baseName ? "faust2sc",
+  supercollider,
+  makeWrapper,
+  python3,
+  stdenv,
+}@args:
+let
+  faustDefaults = faust.faust2ApplBase (
+    args
+    // {
+      baseName = "${baseName}.py";
+    }
+  );
+in
+stdenv.mkDerivation (
+  faustDefaults
+  // {
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    propagatedBuildInputs = [
+      python3
+      faust
+      supercollider
+    ];
+
+    postInstall = ''
+      mv "$out/bin/${baseName}.py" "$out"/bin/${baseName}
+    '';
+
+    postFixup = ''
+      wrapProgram "$out"/bin/${baseName} \
+        --append-flags "--import-dir ${faust}/share/faust" \
+        --append-flags "--architecture-dir ${faust}/share/faust" \
+        --append-flags "--architecture-dir ${faust}/include" \
+        --append-flags "-p ${supercollider}" \
+        --prefix PATH : "$PATH"
+    '';
+  }
+)
diff --git a/pkgs/by-name/fa/faustlive/package.nix b/pkgs/by-name/fa/faustlive/package.nix
new file mode 100644
index 000000000000..d7830565fcc8
--- /dev/null
+++ b/pkgs/by-name/fa/faustlive/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  which,
+  alsa-lib,
+  curl,
+  faust,
+  flac,
+  gnutls,
+  libjack2,
+  libmicrohttpd,
+  libmpg123,
+  libogg,
+  libopus,
+  libsndfile,
+  libtasn1,
+  libvorbis,
+  libxcb,
+  llvm,
+  p11-kit,
+  qrencode,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "faustlive";
+  version = "2.5.17";
+  src = fetchFromGitHub {
+    owner = "grame-cncm";
+    repo = "faustlive";
+    rev = version;
+    hash = "sha256-RqtdDkP63l/30sL5PDocvpar5TI4LdKfeeliSNeOHog=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # move mutex initialization outside assert call
+    # https://github.com/grame-cncm/faustlive/pull/59
+    (fetchpatch {
+      name = "initalize-mutexes.patch";
+      url = "https://github.com/grame-cncm/faustlive/commit/fdd46b12202def9731b9ed2f6363287af16be892.patch";
+      hash = "sha256-yH95Y4Jbqgs8siE9rtutmu5C2sNZwQMJzCgDYqNBDj4=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    faust
+    llvm
+    pkg-config
+    qt5.wrapQtAppsHook
+    which
+  ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    faust
+    flac
+    gnutls
+    libjack2
+    libmicrohttpd
+    libmpg123
+    libogg
+    libopus
+    libsndfile
+    libtasn1
+    libvorbis
+    libxcb
+    llvm
+    p11-kit
+    qrencode
+    qt5.qtbase
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+  ];
+
+  postPatch = "cd Build";
+
+  meta = with lib; {
+    description = "Standalone just-in-time Faust compiler";
+    mainProgram = "FaustLive";
+    longDescription = ''
+      FaustLive is a standalone just-in-time Faust compiler. It tries to bring
+      together the convenience of a standalone interpreted language with the
+      efficiency of a compiled language. It's ideal for fast prototyping.
+    '';
+    homepage = "https://faust.grame.fr/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3614d0bc6f72..9c07ff914deb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16204,31 +16204,7 @@ with pkgs;
   # this driver ships with pre-compiled 32-bit binary libraries
   cnijfilter_2_80 = pkgsi686Linux.callPackage ../misc/cups/drivers/cnijfilter_2_80 { };
 
-  faust = res.faust2;
-
-  faust2 = callPackage ../applications/audio/faust/faust2.nix { };
-
-  faust2alqt = libsForQt5.callPackage ../applications/audio/faust/faust2alqt.nix { };
-
-  faust2alsa = callPackage ../applications/audio/faust/faust2alsa.nix { };
-
-  faust2csound = callPackage ../applications/audio/faust/faust2csound.nix { };
-
-  faust2sc = callPackage ../applications/audio/faust/faust2sc.nix { };
-
-  faust2firefox = callPackage ../applications/audio/faust/faust2firefox.nix { };
-
-  faust2jack = callPackage ../applications/audio/faust/faust2jack.nix { };
-
-  faust2jackrust = callPackage ../applications/audio/faust/faust2jackrust.nix { };
-
-  faust2jaqt = libsForQt5.callPackage ../applications/audio/faust/faust2jaqt.nix { };
-
-  faust2ladspa = callPackage ../applications/audio/faust/faust2ladspa.nix { };
-
-  faust2lv2 = libsForQt5.callPackage ../applications/audio/faust/faust2lv2.nix { };
-
-  faustlive = callPackage ../applications/audio/faust/faustlive.nix { };
+  faust = faust2;
 
   flashprint = libsForQt5.callPackage ../applications/misc/flashprint { };
 
