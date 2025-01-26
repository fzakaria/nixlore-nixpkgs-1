From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] avidemux: move to pkgs/by-name
Date: Sun, 26 Jan 2025 08:09:47 +0000
Message-ID: <376912.patch.4b19f0fa2ea2@nixpkgs.nixlore.dev>
In-Reply-To: <376912@nixpkgs.nixlore.dev>
References: <376912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376912/commits/4b19f0fa2ea2a7fd62d6aae3827d0ac480343feb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/avidemux/bootstrap_logging.patch    |  26 ---
 pkgs/applications/video/avidemux/default.nix  | 176 ------------------
 .../video/avidemux/dynamic_install_dir.patch  |  12 --
 .../av/avidemux/bootstrap_logging.patch       |  26 +++
 .../av/avidemux/dynamic_install_dir.patch     |  12 ++
 pkgs/by-name/av/avidemux/package.nix          | 176 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 214 insertions(+), 216 deletions(-)
 delete mode 100644 pkgs/applications/video/avidemux/bootstrap_logging.patch
 delete mode 100644 pkgs/applications/video/avidemux/default.nix
 delete mode 100644 pkgs/applications/video/avidemux/dynamic_install_dir.patch
 create mode 100644 pkgs/by-name/av/avidemux/bootstrap_logging.patch
 create mode 100644 pkgs/by-name/av/avidemux/dynamic_install_dir.patch
 create mode 100644 pkgs/by-name/av/avidemux/package.nix

diff --git a/pkgs/applications/video/avidemux/bootstrap_logging.patch b/pkgs/applications/video/avidemux/bootstrap_logging.patch
deleted file mode 100644
index 8f45251d26c2..000000000000
--- a/pkgs/applications/video/avidemux/bootstrap_logging.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/bootStrap.bash b/bootStrap.bash
-index 646a5e048..6429199ba 100644
---- a/bootStrap.bash
-+++ b/bootStrap.bash
-@@ -4,6 +4,7 @@
- #
- # By default we use qt5 now
- #
-+set -e # hard fail if something fails
- packages_ext=""
- rebuild=0
- do_core=1
-@@ -66,10 +67,10 @@ Process()
-         fi
-         cd $BUILDDIR 
-         cmake $COMPILER $PKG $FAKEROOT $QT_FLAVOR -DCMAKE_EDIT_COMMAND=vim $INSTALL_PREFIX $EXTRA $BUILD_QUIRKS $ASAN $DEBUG -G "$BUILDER" $SOURCEDIR || fail cmakeZ
--        make  $PARAL >& /tmp/log$BUILDDIR || fail "make, result in /tmp/log$BUILDDIR"
--	if  [ "x$PKG" != "x" ] ; then
-+        make  $PARAL
-+        if  [ "x$PKG" != "x" ] ; then
-           $FAKEROOT_COMMAND make package DESTDIR=$FAKEROOT_DIR/tmp || fail package
--	fi
-+        fi
-         # we need the make install so that other packcges can be built against this one
-         make install DESTDIR=$FAKEROOT_DIR
- }
diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
deleted file mode 100644
index 2e7275372514..000000000000
--- a/pkgs/applications/video/avidemux/default.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  zlib,
-  gettext,
-  libvdpau,
-  libva,
-  libXv,
-  sqlite,
-  yasm,
-  freetype,
-  fontconfig,
-  fribidi,
-  makeWrapper,
-  libXext,
-  libGLU,
-  qttools,
-  qtbase,
-  wrapQtAppsHook,
-  alsa-lib,
-  withX265 ? true,
-  x265,
-  withX264 ? true,
-  x264,
-  withXvid ? true,
-  xvidcore,
-  withLAME ? true,
-  lame,
-  withFAAC ? false,
-  faac,
-  withVorbis ? true,
-  libvorbis,
-  withPulse ? true,
-  libpulseaudio,
-  withFAAD ? true,
-  faad2,
-  withOpus ? true,
-  libopus,
-  withVPX ? true,
-  libvpx,
-  withQT ? true,
-  withCLI ? true,
-  default ? "qt5",
-  withPlugins ? true,
-}:
-
-assert withQT -> qttools != null && qtbase != null;
-assert default != "qt5" -> default == "cli";
-assert !withQT -> default != "qt5";
-
-stdenv.mkDerivation rec {
-  pname = "avidemux";
-  version = "2.8.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/avidemux/avidemux/${version}/avidemux_${version}.tar.gz";
-    sha256 = "sha256-d9m9yoaDzlfBkradIHz6t8+Sp3Wc4PY/o3tcjkKtPaI=";
-  };
-
-  patches = [
-    ./dynamic_install_dir.patch
-    ./bootstrap_logging.patch
-    # x265 API change in 4.1 breaks build
-    # See discussion in https://avidemux.org/smif/index.php/topic,19995.msg97494.html#msg97494
-    (fetchpatch {
-      name = "fix_build_with_x265_4_1.patch";
-      url = "https://github.com/mean00/avidemux2/commit/c16d32a67cdb012db093472ad3776713939a30d1.patch";
-      hash = "sha256-5QqocvYaY/phyvSX2lhTzeAi+z9Wgqs+ITR0cXReps4=";
-    })
-  ];
-
-  postPatch = ''
-    cp ${
-      fetchpatch {
-        # Backport fix for binutils-2.41.
-        name = "binutils-2.41.patch";
-        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
-        hash = "sha256-s9PcYbt0mFb2wvgMcFL1J+2OS6Sxyd2wYkGzLr2qd9M=";
-        stripLen = 1;
-      }
-    } avidemux_core/ffmpeg_package/patches/
-  '';
-
-  nativeBuildInputs = [
-    yasm
-    cmake
-    pkg-config
-    makeWrapper
-  ] ++ lib.optional withQT wrapQtAppsHook;
-  buildInputs =
-    [
-      zlib
-      gettext
-      libvdpau
-      libva
-      libXv
-      sqlite
-      fribidi
-      fontconfig
-      freetype
-      alsa-lib
-      libXext
-      libGLU
-    ]
-    ++ lib.optional withX264 x264
-    ++ lib.optional withX265 x265
-    ++ lib.optional withXvid xvidcore
-    ++ lib.optional withLAME lame
-    ++ lib.optional withFAAC faac
-    ++ lib.optional withVorbis libvorbis
-    ++ lib.optional withPulse libpulseaudio
-    ++ lib.optional withFAAD faad2
-    ++ lib.optional withOpus libopus
-    ++ lib.optionals withQT [
-      qttools
-      qtbase
-    ]
-    ++ lib.optional withVPX libvpx;
-
-  dontWrapQtApps = true;
-
-  buildCommand =
-    let
-      wrapWith =
-        makeWrapper: filename:
-        "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
-      wrapQtApp = wrapWith "wrapQtApp";
-      wrapProgram = wrapWith "wrapProgram";
-    in
-    ''
-      unpackPhase
-      cd "$sourceRoot"
-      patchPhase
-
-      ${stdenv.shell} bootStrap.bash \
-        --with-core \
-        ${if withQT then "--with-qt" else "--without-qt"} \
-        ${if withCLI then "--with-cli" else "--without-cli"} \
-        ${if withPlugins then "--with-plugins" else "--without-plugins"}
-
-      mkdir $out
-      cp -R install/usr/* $out
-
-      ${wrapProgram "$out/bin/avidemux3_cli"}
-
-      ${lib.optionalString withQT ''
-        ${wrapQtApp "$out/bin/avidemux3_qt5"}
-        ${wrapQtApp "$out/bin/avidemux3_jobs_qt5"}
-      ''}
-
-      ln -s "$out/bin/avidemux3_${default}" "$out/bin/avidemux"
-
-      # make the install path match the rpath
-      if [[ -d ''${!outputLib}/lib64 ]]; then
-        mv ''${!outputLib}/lib64 ''${!outputLib}/lib
-        ln -s lib ''${!outputLib}/lib64
-      fi
-      fixupPhase
-    '';
-
-  meta = with lib; {
-    homepage = "http://fixounet.free.fr/avidemux/";
-    description = "Free video editor designed for simple video editing tasks";
-    maintainers = with maintainers; [ abbradar ];
-    # "CPU not supported" errors on AArch64
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    license = licenses.gpl2;
-  };
-}
diff --git a/pkgs/applications/video/avidemux/dynamic_install_dir.patch b/pkgs/applications/video/avidemux/dynamic_install_dir.patch
deleted file mode 100644
index 803cde02ec2e..000000000000
--- a/pkgs/applications/video/avidemux/dynamic_install_dir.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru3 avidemux_2.6.15-old/avidemux_core/ADM_core/src/ADM_folder_linux.cpp avidemux_2.6.15/avidemux_core/ADM_core/src/ADM_folder_linux.cpp
---- avidemux_2.6.15-old/avidemux_core/ADM_core/src/ADM_folder_linux.cpp	2016-11-23 02:13:41.406566362 +0300
-+++ avidemux_2.6.15/avidemux_core/ADM_core/src/ADM_folder_linux.cpp	2016-11-23 02:14:33.433566147 +0300
-@@ -92,7 +92,7 @@
- 
- char *ADM_getInstallRelativePath(const char *base1, const char *base2, const char *base3)
- {
--	return ADM_getRelativePath(ADM_INSTALL_DIR, base1, base2, base3);
-+	return ADM_getRelativePath(getenv("ADM_ROOT_DIR"), base1, base2, base3);
- }
- const std::string ADM_getI8NDir(const std::string &flavor)
- {
diff --git a/pkgs/by-name/av/avidemux/bootstrap_logging.patch b/pkgs/by-name/av/avidemux/bootstrap_logging.patch
new file mode 100644
index 000000000000..8f45251d26c2
--- /dev/null
+++ b/pkgs/by-name/av/avidemux/bootstrap_logging.patch
@@ -0,0 +1,26 @@
+diff --git a/bootStrap.bash b/bootStrap.bash
+index 646a5e048..6429199ba 100644
+--- a/bootStrap.bash
++++ b/bootStrap.bash
+@@ -4,6 +4,7 @@
+ #
+ # By default we use qt5 now
+ #
++set -e # hard fail if something fails
+ packages_ext=""
+ rebuild=0
+ do_core=1
+@@ -66,10 +67,10 @@ Process()
+         fi
+         cd $BUILDDIR 
+         cmake $COMPILER $PKG $FAKEROOT $QT_FLAVOR -DCMAKE_EDIT_COMMAND=vim $INSTALL_PREFIX $EXTRA $BUILD_QUIRKS $ASAN $DEBUG -G "$BUILDER" $SOURCEDIR || fail cmakeZ
+-        make  $PARAL >& /tmp/log$BUILDDIR || fail "make, result in /tmp/log$BUILDDIR"
+-	if  [ "x$PKG" != "x" ] ; then
++        make  $PARAL
++        if  [ "x$PKG" != "x" ] ; then
+           $FAKEROOT_COMMAND make package DESTDIR=$FAKEROOT_DIR/tmp || fail package
+-	fi
++        fi
+         # we need the make install so that other packcges can be built against this one
+         make install DESTDIR=$FAKEROOT_DIR
+ }
diff --git a/pkgs/by-name/av/avidemux/dynamic_install_dir.patch b/pkgs/by-name/av/avidemux/dynamic_install_dir.patch
new file mode 100644
index 000000000000..803cde02ec2e
--- /dev/null
+++ b/pkgs/by-name/av/avidemux/dynamic_install_dir.patch
@@ -0,0 +1,12 @@
+diff -ru3 avidemux_2.6.15-old/avidemux_core/ADM_core/src/ADM_folder_linux.cpp avidemux_2.6.15/avidemux_core/ADM_core/src/ADM_folder_linux.cpp
+--- avidemux_2.6.15-old/avidemux_core/ADM_core/src/ADM_folder_linux.cpp	2016-11-23 02:13:41.406566362 +0300
++++ avidemux_2.6.15/avidemux_core/ADM_core/src/ADM_folder_linux.cpp	2016-11-23 02:14:33.433566147 +0300
+@@ -92,7 +92,7 @@
+ 
+ char *ADM_getInstallRelativePath(const char *base1, const char *base2, const char *base3)
+ {
+-	return ADM_getRelativePath(ADM_INSTALL_DIR, base1, base2, base3);
++	return ADM_getRelativePath(getenv("ADM_ROOT_DIR"), base1, base2, base3);
+ }
+ const std::string ADM_getI8NDir(const std::string &flavor)
+ {
diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
new file mode 100644
index 000000000000..c08cfd2f49a0
--- /dev/null
+++ b/pkgs/by-name/av/avidemux/package.nix
@@ -0,0 +1,176 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  zlib,
+  gettext,
+  libvdpau,
+  libva,
+  libXv,
+  sqlite,
+  yasm,
+  freetype,
+  fontconfig,
+  fribidi,
+  makeWrapper,
+  libXext,
+  libGLU,
+  alsa-lib,
+  withX265 ? true,
+  x265,
+  withX264 ? true,
+  x264,
+  withXvid ? true,
+  xvidcore,
+  withLAME ? true,
+  lame,
+  withFAAC ? false,
+  faac,
+  withVorbis ? true,
+  libvorbis,
+  withPulse ? true,
+  libpulseaudio,
+  withFAAD ? true,
+  faad2,
+  withOpus ? true,
+  libopus,
+  withVPX ? true,
+  libvpx,
+  withQT ? true,
+  libsForQt5,
+  withCLI ? true,
+  default ? "qt5",
+  withPlugins ? true,
+}:
+
+assert default != "qt5" -> default == "cli";
+assert !withQT -> default != "qt5";
+
+stdenv.mkDerivation rec {
+  pname = "avidemux";
+  version = "2.8.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/avidemux/avidemux/${version}/avidemux_${version}.tar.gz";
+    sha256 = "sha256-d9m9yoaDzlfBkradIHz6t8+Sp3Wc4PY/o3tcjkKtPaI=";
+  };
+
+  patches = [
+    ./dynamic_install_dir.patch
+    ./bootstrap_logging.patch
+    # x265 API change in 4.1 breaks build
+    # See discussion in https://avidemux.org/smif/index.php/topic,19995.msg97494.html#msg97494
+    (fetchpatch {
+      name = "fix_build_with_x265_4_1.patch";
+      url = "https://github.com/mean00/avidemux2/commit/c16d32a67cdb012db093472ad3776713939a30d1.patch";
+      hash = "sha256-5QqocvYaY/phyvSX2lhTzeAi+z9Wgqs+ITR0cXReps4=";
+    })
+  ];
+
+  postPatch = ''
+    cp ${
+      fetchpatch {
+        # Backport fix for binutils-2.41.
+        name = "binutils-2.41.patch";
+        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
+        hash = "sha256-s9PcYbt0mFb2wvgMcFL1J+2OS6Sxyd2wYkGzLr2qd9M=";
+        stripLen = 1;
+      }
+    } avidemux_core/ffmpeg_package/patches/
+  '';
+
+  nativeBuildInputs = [
+    yasm
+    cmake
+    pkg-config
+    makeWrapper
+  ] ++ lib.optional withQT libsForQt5.wrapQtAppsHook;
+  buildInputs =
+    [
+      zlib
+      gettext
+      libvdpau
+      libva
+      libXv
+      sqlite
+      fribidi
+      fontconfig
+      freetype
+      alsa-lib
+      libXext
+      libGLU
+    ]
+    ++ lib.optional withX264 x264
+    ++ lib.optional withX265 x265
+    ++ lib.optional withXvid xvidcore
+    ++ lib.optional withLAME lame
+    ++ lib.optional withFAAC faac
+    ++ lib.optional withVorbis libvorbis
+    ++ lib.optional withPulse libpulseaudio
+    ++ lib.optional withFAAD faad2
+    ++ lib.optional withOpus libopus
+    ++ lib.optionals withQT (
+      with libsForQt5;
+      [
+        qttools
+        qtbase
+      ]
+    )
+    ++ lib.optional withVPX libvpx;
+
+  dontWrapQtApps = true;
+
+  buildCommand =
+    let
+      wrapWith =
+        makeWrapper: filename:
+        "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
+      wrapQtApp = wrapWith "wrapQtApp";
+      wrapProgram = wrapWith "wrapProgram";
+    in
+    ''
+      unpackPhase
+      cd "$sourceRoot"
+      patchPhase
+
+      ${stdenv.shell} bootStrap.bash \
+        --with-core \
+        ${if withQT then "--with-qt" else "--without-qt"} \
+        ${if withCLI then "--with-cli" else "--without-cli"} \
+        ${if withPlugins then "--with-plugins" else "--without-plugins"}
+
+      mkdir $out
+      cp -R install/usr/* $out
+
+      ${wrapProgram "$out/bin/avidemux3_cli"}
+
+      ${lib.optionalString withQT ''
+        ${wrapQtApp "$out/bin/avidemux3_qt5"}
+        ${wrapQtApp "$out/bin/avidemux3_jobs_qt5"}
+      ''}
+
+      ln -s "$out/bin/avidemux3_${default}" "$out/bin/avidemux"
+
+      # make the install path match the rpath
+      if [[ -d ''${!outputLib}/lib64 ]]; then
+        mv ''${!outputLib}/lib64 ''${!outputLib}/lib
+        ln -s lib ''${!outputLib}/lib64
+      fi
+      fixupPhase
+    '';
+
+  meta = with lib; {
+    homepage = "http://fixounet.free.fr/avidemux/";
+    description = "Free video editor designed for simple video editing tasks";
+    maintainers = with maintainers; [ abbradar ];
+    # "CPU not supported" errors on AArch64
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 257671f33092..f4256f6998bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12972,8 +12972,6 @@ with pkgs;
 
   ausweisapp = qt6Packages.callPackage ../applications/misc/ausweisapp { };
 
-  avidemux = libsForQt5.callPackage ../applications/video/avidemux { };
-
   awesome = callPackage ../applications/window-managers/awesome {
     cairo = cairo.override { xcbSupport = true; };
     inherit (texFunctions) fontsConf;
