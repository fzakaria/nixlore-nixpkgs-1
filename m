From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] treewide: move tcl libraries under tclPackages
Date: Thu, 26 Sep 2024 19:19:19 +0000
Message-ID: <344716.patch.e219b3dc566d@nixpkgs.nixlore.dev>
In-Reply-To: <344716@nixpkgs.nixlore.dev>
References: <344716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344716/commits/e219b3dc566d5de5801610f3c8a9e782d1e24e3c
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/therion/default.nix    |  10 +-
 .../science/electronics/openroad/default.nix  |   4 +-
 .../version-management/fossil/default.nix     |   4 +-
 pkgs/by-name/em/emacspeak/package.nix         |   6 +-
 pkgs/by-name/ke/keydb/package.nix             |  15 +-
 pkgs/by-name/pd/pdf4tcl/package.nix           |  29 --
 pkgs/by-name/re/remind/package.nix            |   4 +-
 pkgs/by-name/tc/tclcurl/package.nix           |  33 --
 pkgs/by-name/tc/tclmagick/package.nix         |  38 ---
 pkgs/by-name/tc/tcludp/package.nix            |  39 ---
 pkgs/by-name/tc/tclvfs/package.nix            |  28 --
 pkgs/by-name/td/tdom/package.nix              |  40 ---
 pkgs/by-name/xf/xfs-undelete/package.nix      |   4 +-
 pkgs/development/compilers/critcl/default.nix |  46 ---
 .../python/cpython/2.7/default.nix            |   6 +-
 .../interpreters/python/cpython/default.nix   |   6 +-
 .../interpreters/python/pypy/default.nix      |   4 +-
 .../interpreters/tclreadline/default.nix      |  66 ----
 .../development/libraries/bwidget/default.nix |  27 --
 .../development/libraries/incrtcl/default.nix |  39 ---
 pkgs/development/libraries/itktcl/default.nix |  38 ---
 .../libraries/mustache-tcl/default.nix        |  32 --
 .../libraries/tcl-fcgi/default.nix            |  31 --
 pkgs/development/libraries/tcllib/default.nix |  28 --
 pkgs/development/libraries/tcltls/default.nix |  25 --
 pkgs/development/libraries/tclx/default.nix   |  30 --
 pkgs/development/libraries/tix/default.nix    |  64 ----
 .../tix/duplicated-xlowerwindow.patch         |  49 ---
 .../libraries/tix/fix-clang16.patch           | 215 -------------
 pkgs/development/libraries/tkimg/default.nix  |  30 --
 pkgs/development/libraries/wapp/default.nix   |  32 --
 pkgs/development/r-modules/default.nix        |   6 +-
 .../by-name/bw/bwidget/package.nix            |  27 ++
 .../0004-enable-cross-compilation.patch       | 295 ++++++++++++++++++
 .../ex/expect/fix-build-time-run-tcl.patch    |  11 +
 .../ex/expect/fix-darwin-bsd-clang16.patch    |  36 +++
 .../ex/expect/freebsd-unversioned.patch       |  14 +
 .../tcl-modules/by-name/ex/expect/package.nix |  63 ++++
 .../by-name/in/incrtcl/package.nix            |  39 +++
 .../tcl-modules/by-name/it/itktcl/package.nix |  38 +++
 .../by-name/mu/mustache-tcl/package.nix       |  32 ++
 .../by-name/pd/pdf4tcl/package.nix            |  29 ++
 .../by-name/tc/tcl-fcgi/package.nix           |  31 ++
 .../by-name/tc/tclcurl/package.nix            |  33 ++
 .../tcl-modules/by-name/tc/tcllib/package.nix |  28 ++
 .../by-name/tc/tclmagick/package.nix          |  38 +++
 .../by-name/tc/tclreadline/package.nix        |  66 ++++
 .../tcl-modules/by-name/tc/tcltls/package.nix |  25 ++
 .../tcl-modules/by-name/tc/tcludp/package.nix |  39 +++
 .../tcl-modules/by-name/tc/tclvfs/package.nix |  28 ++
 .../tcl-modules/by-name/tc/tclx/package.nix   |  30 ++
 .../tcl-modules/by-name/td/tdom/package.nix   |  40 +++
 .../ti/tix/duplicated-xlowerwindow.patch      |  49 +++
 .../by-name/ti/tix/fix-clang16.patch          | 215 +++++++++++++
 .../tcl-modules/by-name/ti/tix/package.nix    |  64 ++++
 .../tcl-modules/by-name/tk/tkimg/package.nix  |  30 ++
 .../tcl-modules/by-name/wa/wapp/package.nix   |  32 ++
 .../tcl-modules/critcl/default.nix            |  47 +++
 pkgs/development/tools/nagelfar/default.nix   |   4 +-
 pkgs/games/tcl2048/default.nix                |   4 +-
 .../0004-enable-cross-compilation.patch       | 295 ------------------
 pkgs/tools/misc/expect/default.nix            |  63 ----
 .../misc/expect/fix-build-time-run-tcl.patch  |  11 -
 .../misc/expect/fix-darwin-bsd-clang16.patch  |  36 ---
 .../misc/expect/freebsd-unversioned.patch     |  14 -
 pkgs/top-level/aliases.nix                    |  18 ++
 pkgs/top-level/all-packages.nix               |  29 +-
 pkgs/top-level/perl-packages.nix              |   4 +-
 pkgs/top-level/tcl-packages.nix               |   3 +
 69 files changed, 1443 insertions(+), 1445 deletions(-)
 delete mode 100644 pkgs/by-name/pd/pdf4tcl/package.nix
 delete mode 100644 pkgs/by-name/tc/tclcurl/package.nix
 delete mode 100644 pkgs/by-name/tc/tclmagick/package.nix
 delete mode 100644 pkgs/by-name/tc/tcludp/package.nix
 delete mode 100644 pkgs/by-name/tc/tclvfs/package.nix
 delete mode 100644 pkgs/by-name/td/tdom/package.nix
 delete mode 100644 pkgs/development/compilers/critcl/default.nix
 delete mode 100644 pkgs/development/interpreters/tclreadline/default.nix
 delete mode 100644 pkgs/development/libraries/bwidget/default.nix
 delete mode 100644 pkgs/development/libraries/incrtcl/default.nix
 delete mode 100644 pkgs/development/libraries/itktcl/default.nix
 delete mode 100644 pkgs/development/libraries/mustache-tcl/default.nix
 delete mode 100644 pkgs/development/libraries/tcl-fcgi/default.nix
 delete mode 100644 pkgs/development/libraries/tcllib/default.nix
 delete mode 100644 pkgs/development/libraries/tcltls/default.nix
 delete mode 100644 pkgs/development/libraries/tclx/default.nix
 delete mode 100644 pkgs/development/libraries/tix/default.nix
 delete mode 100644 pkgs/development/libraries/tix/duplicated-xlowerwindow.patch
 delete mode 100644 pkgs/development/libraries/tix/fix-clang16.patch
 delete mode 100644 pkgs/development/libraries/tkimg/default.nix
 delete mode 100644 pkgs/development/libraries/wapp/default.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect/0004-enable-cross-compilation.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect/fix-build-time-run-tcl.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect/fix-darwin-bsd-clang16.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect/freebsd-unversioned.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/it/itktcl/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/td/tdom/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/ti/tix/duplicated-xlowerwindow.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ti/tix/fix-clang16.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ti/tix/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/wa/wapp/package.nix
 create mode 100644 pkgs/development/tcl-modules/critcl/default.nix
 delete mode 100644 pkgs/tools/misc/expect/0004-enable-cross-compilation.patch
 delete mode 100644 pkgs/tools/misc/expect/default.nix
 delete mode 100644 pkgs/tools/misc/expect/fix-build-time-run-tcl.patch
 delete mode 100644 pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch
 delete mode 100644 pkgs/tools/misc/expect/freebsd-unversioned.patch

diff --git a/pkgs/applications/misc/therion/default.nix b/pkgs/applications/misc/therion/default.nix
index fbe734ddc1b6..3dd72b9f6829 100644
--- a/pkgs/applications/misc/therion/default.nix
+++ b/pkgs/applications/misc/therion/default.nix
@@ -5,10 +5,9 @@
 , pkg-config
 , perl
 , tcl
-, tcllib
+, tclPackages
 , tk
 , expat
-, bwidget
 , python3
 , texliveTeTeX
 , survex
@@ -25,7 +24,6 @@
 , sqlite
 , libtiff
 , curl
-, tkimg
 }:
 
 stdenv.mkDerivation rec {
@@ -59,7 +57,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     expat
-    tkimg
+    tclPackages.tkimg
     proj
     wxGTK32
     vtk
@@ -74,8 +72,8 @@ stdenv.mkDerivation rec {
     curl
     fmt
     tcl
-    tcllib
-    bwidget
+    tclPackages.tcllib
+    tclPackages.bwidget
   ];
 
   fixupPhase = ''
diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
index 65bf094c2a2c..cae21d7bba4b 100644
--- a/pkgs/applications/science/electronics/openroad/default.nix
+++ b/pkgs/applications/science/electronics/openroad/default.nix
@@ -26,7 +26,7 @@
 , readline
 , spdlog
 , tcl
-, tcllib
+, tclPackages
 , xorg
 , yosys
 , zlib
@@ -72,7 +72,7 @@ mkDerivation rec {
     readline
     spdlog
     tcl
-    tcllib
+    tclPackages.tcllib
     yosys
     xorg.libX11
     zlib
diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
index a00cc8e78cc7..77658b58f260 100644
--- a/pkgs/applications/version-management/fossil/default.nix
+++ b/pkgs/applications/version-management/fossil/default.nix
@@ -12,7 +12,7 @@
 , sqlite
 , ed
 , which
-, tcllib
+, tclPackages
 , withJson ? true
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   # required for build time tool `./tools/translate.c`
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  nativeBuildInputs = [ installShellFiles tcl tcllib ];
+  nativeBuildInputs = [ installShellFiles tcl tclPackages.tcllib ];
 
   buildInputs = [ zlib openssl readline which ed ]
     ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
index 6c18af7807ea..3e9b753be964 100644
--- a/pkgs/by-name/em/emacspeak/package.nix
+++ b/pkgs/by-name/em/emacspeak/package.nix
@@ -5,7 +5,7 @@
 , makeWrapper
 , stdenv
 , tcl
-, tclx
+, tclPackages
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     espeak-ng
     tcl
-    tclx
+    tclPackages.tclx
   ];
 
   strictDeps = true;
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     find "$d" -type f -not -executable -execdir chmod 644 {} +
     makeWrapper ${lib.getExe emacs} $out/bin/emacspeak \
         --set DTK_PROGRAM "${placeholder "out"}/share/emacs/site-lisp/emacspeak/servers/espeak" \
-        --set TCLLIBPATH "${tclx}/lib" \
+        --set TCLLIBPATH "${tclPackages.tclx}/lib" \
         --add-flags '-l "${placeholder "out"}/share/emacs/site-lisp/emacspeak/lisp/emacspeak-setup.elc"'
   '';
 
diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
index 265f8a884fcb..ed6ba8bd518c 100644
--- a/pkgs/by-name/ke/keydb/package.nix
+++ b/pkgs/by-name/ke/keydb/package.nix
@@ -12,7 +12,7 @@
   jemalloc,
   which,
   tcl,
-  tcltls,
+  tclPackages,
   ps,
   getconf,
   nixosTests,
@@ -60,11 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   # darwin currently lacks a pure `pgrep` which is extensively used here
   doCheck = !stdenv.hostPlatform.isDarwin;
-  nativeCheckInputs = [
-    which
-    tcl
-    ps
-  ] ++ lib.optionals stdenv.hostPlatform.isStatic [ getconf ] ++ lib.optionals tlsSupport [ tcltls ];
+  nativeCheckInputs =
+    [
+      which
+      tcl
+      ps
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isStatic [ getconf ]
+    ++ lib.optionals tlsSupport [ tclPackages.tcltls ];
   checkPhase = ''
     runHook preCheck
 
diff --git a/pkgs/by-name/pd/pdf4tcl/package.nix b/pkgs/by-name/pd/pdf4tcl/package.nix
deleted file mode 100644
index 94ba20ebd742..000000000000
--- a/pkgs/by-name/pd/pdf4tcl/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  tcl,
-  fetchzip,
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "pdf4tcl";
-  version = "0.9.4";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/pdf4tcl/pdf4tcl${lib.replaceStrings [ "." ] [ "" ] version}.tar.gz";
-    hash = "sha256-lmSt0UQDfUef8S7zevAvvbeWB/vd6jLbKz7Y5A7xJm4=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib/pdf4tcl
-    cp -r * $out/lib/pdf4tcl/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Tcl package for generating PDF files";
-    homepage = "https://pdf4tcl.sourceforge.net/";
-    license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index bbeadc7773cd..eb01ac3c885d 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   tk,
-  tcllib,
+  tclPackages,
   tcl,
   tkremind ? null,
   withGui ?
@@ -23,7 +23,7 @@ tcl.mkTclDerivation rec {
   };
 
   propagatedBuildInputs = lib.optionals withGui [
-    tcllib
+    tclPackages.tcllib
     tk
   ];
 
diff --git a/pkgs/by-name/tc/tclcurl/package.nix b/pkgs/by-name/tc/tclcurl/package.nix
deleted file mode 100644
index 2bcfef25a3bd..000000000000
--- a/pkgs/by-name/tc/tclcurl/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  tcl,
-  fetchFromGitHub,
-  curl,
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tclcurl";
-  version = "7.22.1";
-
-  src = fetchFromGitHub {
-    owner = "flightaware";
-    repo = "tclcurl-fa";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-XQuP+SiqvGX3ckBShUxsGBADjV3QdvYpU4hW6LMbMMQ=";
-  };
-
-  buildInputs = [ curl ];
-
-  # Uses curl-config
-  strictDeps = false;
-
-  makeFlags = [ "LDFLAGS=-lcurl" ];
-
-  meta = {
-    description = "Curl support in Tcl";
-    homepage = "https://github.com/flightaware/tclcurl-fa";
-    changelog = "https://github.com/flightaware/tclcurl-fa/blob/master/ChangeLog.txt";
-    license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/by-name/tc/tclmagick/package.nix b/pkgs/by-name/tc/tclmagick/package.nix
deleted file mode 100644
index f5d0bc4b152f..000000000000
--- a/pkgs/by-name/tc/tclmagick/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  tcl,
-  fetchzip,
-  graphicsmagick,
-  tk,
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tclmagick";
-  version = "1.3.43";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${version}.tar.xz";
-    hash = "sha256-CpZztiBF0HqH4XWIAyE9IbZVpBcgrDzyASv47wTneQ0=";
-  };
-
-  sourceRoot = src.name + "/TclMagick";
-
-  buildInputs = [
-    graphicsmagick
-    tk
-  ];
-
-  configureFlags = [
-    "--with-tk=${lib.getLib tk}/lib"
-    "--with-tkinclude=${lib.getDev tk}/include"
-  ];
-
-  doInstallCheck = true;
-
-  meta = {
-    description = "Tcl and Tk Interfaces to GraphicsMagick and ImageMagick";
-    homepage = "http://www.graphicsmagick.org/TclMagick/doc/";
-    license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/by-name/tc/tcludp/package.nix b/pkgs/by-name/tc/tcludp/package.nix
deleted file mode 100644
index 890b0d4366fc..000000000000
--- a/pkgs/by-name/tc/tcludp/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  tcl,
-  fetchfossil,
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tcludp";
-  version = "1.0.11";
-
-  src = fetchfossil {
-    url = "https://core.tcl-lang.org/tcludp";
-    rev = "ver_" + lib.replaceStrings [ "." ] [ "_" ] version;
-    hash = "sha256-PckGwUqL2r5KJEet8sS4U504G63flX84EkQEkQdMifY=";
-  };
-
-  # Add missing pkgIndex.tcl.in
-  postPatch = ''
-    test ! -e pkgIndex.tcl.in
-    cat > pkgIndex.tcl.in <<EOF
-    package ifneeded @PACKAGE_NAME@ @PACKAGE_VERSION@ \
-    [list load [file join $dir @PKG_LIB_FILE@] @PACKAGE_NAME@]
-    EOF
-  '';
-
-  # Some tests fail because of the sandbox.
-  # However, tcltest always returns exit code 0, so this always succeeds.
-  # https://wuhrr.wordpress.com/2013/09/13/tcltest-part-9-provides-exit-code/
-  doInstallCheck = true;
-
-  installCheckTarget = "test";
-
-  meta = {
-    description = "UDP socket support for Tcl";
-    homepage = "https://core.tcl-lang.org/tcludp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/by-name/tc/tclvfs/package.nix b/pkgs/by-name/tc/tclvfs/package.nix
deleted file mode 100644
index 9ac69b5bb153..000000000000
--- a/pkgs/by-name/tc/tclvfs/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  tcl,
-  fetchzip,
-}:
-
-tcl.mkTclDerivation {
-  pname = "tclvfs";
-  version = "1.4-unstable-2023-11-23";
-
-  src = fetchzip {
-    url = "https://core.tcl-lang.org/tclvfs/tarball/8cdab08997fe82d8/tclvfs-8cdab08997fe82d8.tar.gz";
-    hash = "sha256-DzZ4Puwscbr0KarMyEKeah7jDJy7cfKNBbBSh0boaUw=";
-  };
-
-  meta = {
-    description = "Tcl extension that exposes Tcl's Virtual File System (VFS) subsystem to the script level";
-    homepage = "https://core.tcl.tk/tclvfs";
-    license = lib.licenses.tcltk;
-    longDescription = ''
-      The TclVfs project aims to provide an extension to the Tcl language which
-      allows Virtual Filesystems to be built using Tcl scripts only. It is also
-      a repository of such Tcl-implemented filesystems (metakit, zip, ftp, tar,
-      http, webdav, namespace, url)
-    '';
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/by-name/td/tdom/package.nix b/pkgs/by-name/td/tdom/package.nix
deleted file mode 100644
index a9b96c8d940a..000000000000
--- a/pkgs/by-name/td/tdom/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  tcl,
-  fetchzip,
-  expat,
-  gumbo,
-  pkg-config,
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tdom";
-  version = "0.9.5";
-
-  src = fetchzip {
-    url = "http://tdom.org/downloads/tdom-${version}-src.tgz";
-    hash = "sha256-WjXIVnz+1Z59fQHMHXzQaIRRwfiBHMTBq/p2alGF+Po=";
-  };
-
-  buildInputs = [
-    expat
-    gumbo
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  configureFlags = [
-    "--enable-html5"
-    "--with-expat=${lib.getDev expat}"
-  ];
-
-  doInstallCheck = true;
-  installCheckTarget = "test";
-
-  meta = {
-    description = "XML / DOM / XPath / XSLT / HTML / JSON implementation for Tcl";
-    homepage = "http://www.tdom.org";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/by-name/xf/xfs-undelete/package.nix b/pkgs/by-name/xf/xfs-undelete/package.nix
index 390a19d1f06c..030f3324fc59 100644
--- a/pkgs/by-name/xf/xfs-undelete/package.nix
+++ b/pkgs/by-name/xf/xfs-undelete/package.nix
@@ -4,7 +4,7 @@
 , makeWrapper
 , coreutils
 , tcl-8_6
-, tcllib
+, tclPackages
 , installShellFiles
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     hash = "sha256-ENa/r3+o7abW8iun6V/2LhTVmFVSwVM6v46KXBcKJ1g=";
   };
 
-  buildInputs = [ tcl-8_6 tcllib coreutils ];
+  buildInputs = [ tcl-8_6 tclPackages.tcllib coreutils ];
   nativeBuildInputs = [ makeWrapper tcl-8_6.tclPackageHook installShellFiles ];
 
   tclWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath [ tcl-8_6 ]) ];
diff --git a/pkgs/development/compilers/critcl/default.nix b/pkgs/development/compilers/critcl/default.nix
deleted file mode 100644
index 5caf63d9dba6..000000000000
--- a/pkgs/development/compilers/critcl/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, fetchFromGitHub
-, tcl
-, tcllib
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "critcl";
-  version = "3.2";
-
-  src = fetchFromGitHub {
-    owner = "andreas-kupries";
-    repo = "critcl";
-    rev = version;
-    hash = "sha256-IxScn9ZTlqD9mG9VJLG+TtplLFhhahOiFhQCjxp22Uk=";
-  };
-
-  buildInputs = [
-    tcl
-    tcllib
-  ];
-
-  dontBuild = true;
-  doCheck = true;
-
-  checkPhase = ''
-    runHook preInstall
-    HOME="$(mktemp -d)" tclsh ./build.tcl test
-    runHook postInstall
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    tclsh ./build.tcl install --prefix $out
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Easily embed C code in Tcl";
-    homepage = "https://andreas-kupries.github.io/critcl/";
-    license = licenses.tcltk;
-    mainProgram = "critcl";
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index abb66b38e3cc..4d8e03695de3 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -8,7 +8,7 @@
 , openssl
 , readline
 , sqlite
-, tcl ? null, tk ? null, tix ? null, libX11 ? null, x11Support ? false
+, tcl ? null, tk ? null, tclPackages, libX11 ? null, x11Support ? false
 , zlib
 , self
 , configd, coreutils
@@ -273,8 +273,8 @@ in with passthru; stdenv.mkDerivation ({
 
     setupHook = python-setup-hook sitePackages;
 
-    postPatch = lib.optionalString (x11Support && (tix != null)) ''
-          substituteInPlace "Lib/lib-tk/Tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tix}/lib'"
+    postPatch = lib.optionalString (x11Support && ((tclPackages.tix or null) != null)) ''
+          substituteInPlace "Lib/lib-tk/Tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
     '';
 
     postInstall =
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 37764506e296..32f27a242125 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -35,7 +35,7 @@
 , tzdata
 , withGdbm ? !stdenv.hostPlatform.isWindows, gdbm
 , withReadline ? !stdenv.hostPlatform.isWindows, readline
-, x11Support ? false, tcl, tk, tix, libX11, xorgproto
+, x11Support ? false, tcl, tk, tclPackages, libX11, xorgproto
 
 # splicing/cross
 , pythonAttr ? "python${sourceVersion.major}${sourceVersion.minor}"
@@ -323,10 +323,10 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   '' + optionalString mimetypesSupport ''
     substituteInPlace Lib/mimetypes.py \
       --replace-fail "@mime-types@" "${mailcap}"
-  '' + optionalString (pythonOlder "3.13" && x11Support && (tix != null)) ''
+  '' + optionalString (pythonOlder "3.13" && x11Support && ((tclPackages.tix or null) != null)) ''
     substituteInPlace "Lib/tkinter/tix.py" --replace-fail \
       "os.environ.get('TIX_LIBRARY')" \
-      "os.environ.get('TIX_LIBRARY') or '${tix}/lib'"
+      "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
   '';
 
   env = {
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 3dcbce42cf0a..4e8199af56b3 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, substituteAll, fetchurl
 , zlibSupport ? true, zlib
 , bzip2, pkg-config, libffi, libunwind, Security
-, sqlite, openssl, ncurses, python, expat, tcl, tk, tix, libX11
+, sqlite, openssl, ncurses, python, expat, tcl, tk, tclPackages, libX11
 , gdbm, db, xz, python-setup-hook
 , optimizationLevel ? "jit", boehmgc
 # For the Python package set
@@ -98,7 +98,7 @@ in with passthru; stdenv.mkDerivation rec {
       --replace "multiprocessing.cpu_count()" "$NIX_BUILD_CORES"
 
     substituteInPlace "lib-python/${if isPy3k then "3/tkinter/tix.py" else "2.7/lib-tk/Tix.py"}" \
-      --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tix}/lib'"
+      --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
   '';
 
   buildPhase = ''
diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
deleted file mode 100644
index 57f7f9a7b194..000000000000
--- a/pkgs/development/interpreters/tclreadline/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, automake
-, autoconf
-, libtool
-, readline
-, tcl
-, tk
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tclreadline";
-  version = "2.4.0";
-
-  src = fetchFromGitHub {
-    owner = "flightaware";
-    repo = "tclreadline";
-    rev = "v${version}";
-    sha256 = "sha256-rB2bR0yu/ZFf/WOgo1LeLmciaQA42/LulnqSczmzea8=";
-  };
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-    libtool
-  ];
-  buildInputs = [
-    readline
-    tk
-  ];
-
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
-  configureFlags = [
-    "--enable-tclshrl"
-    "--enable-wishrl"
-    "--with-tk=${tk}/lib"
-    "--with-readline-includes=${readline.dev}/include/readline"
-    "--with-libtool=${libtool}"
-  ];
-
-  # The provided makefile leaves a wrong reference to /build/ in RPATH,
-  # so we fix it after checking that everything is also present in $out
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    needed_libraries=$(ls .libs | grep '\.\(so\|la\)$')
-    for lib in $needed_libraries; do
-      if ! ls $out/lib | grep "$lib"; then
-        echo "$lib was not installed correctly"
-        exit 1
-      fi
-    done
-    for executable in $out/bin/{wishrl,tclshrl}; do
-      patchelf --set-rpath \
-        "$(patchelf --print-rpath "$executable" | sed "s@$builddir/.libs@$out/lib@")" \
-        "$executable"
-    done
-  '';
-
-  meta = with lib; {
-    description = "GNU readline for interactive tcl shells";
-    homepage = "https://github.com/flightaware/tclreadline";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
deleted file mode 100644
index 8a408864c582..000000000000
--- a/pkgs/development/libraries/bwidget/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, fetchurl, tcl, tk }:
-
-tcl.mkTclDerivation rec {
-  pname = "bwidget";
-  version = "1.10.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
-    sha256 = "sha256-61sCvsua+Iv3SldHhd4eMpzzCjZ5EVMJOnkRT6xRw60=";
-  };
-
-  dontBuild = true;
-  propagatedBuildInputs = [ tk ];
-
-  installPhase = ''
-    mkdir -p "$out/lib/bwidget${version}"
-    cp -R *.tcl lang images "$out/lib/bwidget${version}"
-  '';
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/tcllib";
-    description = "High-level widget set for Tcl/Tk";
-    maintainers = with lib.maintainers; [ agbrooks ];
-    license = lib.licenses.tcltk;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/incrtcl/default.nix b/pkgs/development/libraries/incrtcl/default.nix
deleted file mode 100644
index 4558ebbd0dcf..000000000000
--- a/pkgs/development/libraries/incrtcl/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, writeText, tcl }:
-
-tcl.mkTclDerivation rec {
-  pname = "incrtcl";
-  version = "4.2.3";
-
-  src = fetchurl {
-    url    = "mirror://sourceforge/incrtcl/%5BIncr%20Tcl_Tk%5D-source/3.4/itcl${version}.tar.gz";
-    sha256 = "sha256-idOs2GXP3ZY7ECtF+K9hg5REyK6sQ0qk+666gUQPjCY=";
-  };
-
-  enableParallelBuilding = true;
-
-  patchPhase = ''
-    substituteInPlace configure --replace "\''${TCL_SRC_DIR}/generic" "${tcl}/include"
-  '';
-
-  postInstall = ''
-    rmdir $out/bin
-    mv $out/lib/itcl${version}/* $out/lib
-    ln -s libitcl${version}${stdenv.hostPlatform.extensions.sharedLibrary} \
-      $out/lib/libitcl${lib.versions.major version}${stdenv.hostPlatform.extensions.sharedLibrary}
-    rmdir $out/lib/itcl${version}
-  '';
-
-  setupHook = writeText "setup-hook.sh" ''
-    export ITCL_LIBRARY=@out@/lib
-  '';
-
-  outputs = [ "out" "dev" "man" ];
-
-  meta = with lib; {
-    homepage    = "https://incrtcl.sourceforge.net/";
-    description = "Object Oriented Enhancements for Tcl/Tk";
-    license     = licenses.tcltk;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/development/libraries/itktcl/default.nix b/pkgs/development/libraries/itktcl/default.nix
deleted file mode 100644
index b6a4788075f7..000000000000
--- a/pkgs/development/libraries/itktcl/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchurl, tcl, tk, incrtcl }:
-
-tcl.mkTclDerivation rec {
-  pname = "itk-tcl";
-  version = "4.1.0";
-
-  src = fetchurl {
-    url    = "mirror://sourceforge/incrtcl/%5BIncr%20Tcl_Tk%5D-source/3.4/itk${version}.tar.gz";
-    sha256 = "1iy964jfgsfnc1agk1w6bbm44x18ily8d4wmr7cc9z9f4acn2r6s";
-  };
-
-  buildInputs = [ tk incrtcl ];
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--with-tk=${tk}/lib"
-    "--with-itcl=${incrtcl}/lib"
-    "--with-tkinclude=${tk.dev}/include"
-  ];
-
-  postInstall = ''
-    rmdir $out/bin
-    mv $out/lib/itk${version}/* $out/lib
-    ln -s libitk${version}${stdenv.hostPlatform.extensions.sharedLibrary} \
-      $out/lib/libitk${lib.versions.major version}${stdenv.hostPlatform.extensions.sharedLibrary}
-    rmdir $out/lib/itk${version}
-  '';
-
-  outputs = [ "out" "dev" "man" ];
-
-  meta = with lib; {
-    homepage    = "https://incrtcl.sourceforge.net/";
-    description = "Mega-widget toolkit for incr Tk";
-    license     = licenses.tcltk;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/development/libraries/mustache-tcl/default.nix b/pkgs/development/libraries/mustache-tcl/default.nix
deleted file mode 100644
index 063c8ea36f71..000000000000
--- a/pkgs/development/libraries/mustache-tcl/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, fetchFromGitHub, tcl, tcllib }:
-
-tcl.mkTclDerivation rec {
-  pname = "mustache-tcl";
-  version = "1.1.3.4";
-
-  src = fetchFromGitHub {
-    owner = "ianka";
-    repo = "mustache.tcl";
-    rev = "v${version}";
-    sha256 = "sha256-apM57LEZ0Y9hXcEPWrKYOoTVtP5QSqiaQrjTHQc3pc4=";
-  };
-
-  buildInputs = [
-    tcllib
-  ];
-
-  unpackPhase = ''
-    mkdir -p $out/lib/mustache-tcl
-    cp $src/mustache.tcl $out/lib/mustache-tcl/mustache.tcl
-    cp $src/pkgIndex.tcl $out/lib/mustache-tcl/pkgIndex.tcl
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ianka/mustache.tcl";
-    description = "Tcl implementation of the mustache templating language";
-    license = licenses.bsd2;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ nat-418 ];
-  };
-}
-
diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
deleted file mode 100644
index 5451c5186a4e..000000000000
--- a/pkgs/development/libraries/tcl-fcgi/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, fetchFromGitHub, tcl, tclx }:
-
-tcl.mkTclDerivation rec {
-  pname = "tcl-fcgi";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "mpcjanssen";
-    repo = "tcl-fcgi";
-    rev = "62452dbf3177ba9458fbb42457834ca77bdf5a82";
-    sha256 = "sha256-RLuV4ARmGWCJTmhs7DbMWENQGj3d5ZXWb821WrgG0qA=";
-  };
-
-  buildInputs = [
-    tclx
-  ];
-
-  unpackPhase = ''
-    mkdir -p $out/lib/tcl-fcgi
-    cp -r $src/tcl-src/* $out/lib/tcl-fcgi/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/mpcjanssen/tcl-fcgi";
-    description = "Tcl interface for the FastCGI protocol";
-    license = licenses.bsd2;
-    platforms = tclx.meta.platforms;
-    maintainers = with maintainers; [ nat-418 ];
-  };
-}
-
diff --git a/pkgs/development/libraries/tcllib/default.nix b/pkgs/development/libraries/tcllib/default.nix
deleted file mode 100644
index a5bfba8b0559..000000000000
--- a/pkgs/development/libraries/tcllib/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, fetchzip
-, tcl
-, critcl
-, withCritcl ? true
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tcllib";
-  version = "1.21";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
-    hash = "sha256-p8thpRpC+9k/LvbBFaSOIpDXuhMlEWhs0qbrjtKcTzQ=";
-  };
-
-  nativeBuildInputs = lib.optional withCritcl critcl;
-
-  buildFlags = [ "all" ] ++ lib.optional withCritcl "critcl";
-
-  meta = {
-    homepage = "https://core.tcl-lang.org/tcllib/";
-    description = "Tcl-only library of standard routines for Tcl";
-    license = lib.licenses.tcltk;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/development/libraries/tcltls/default.nix b/pkgs/development/libraries/tcltls/default.nix
deleted file mode 100644
index dbc095b64e0b..000000000000
--- a/pkgs/development/libraries/tcltls/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, fetchurl, tcl, openssl }:
-
-tcl.mkTclDerivation rec {
-  pname = "tcltls";
-  version = "1.7.22";
-
-  src = fetchurl {
-    url = "https://core.tcl-lang.org/tcltls/uv/tcltls-${version}.tar.gz";
-    sha256 = "sha256-6E4reideyCxKqp0bH5eG2+Q1jIFekXU5/+f2Z/9Lw7Q=";
-  };
-
-  buildInputs = [ openssl ];
-
-  configureFlags = [
-    "--with-ssl-dir=${openssl.dev}"
-  ];
-
-  meta = {
-    homepage = "https://core.tcl-lang.org/tcltls/index";
-    description = "OpenSSL / RSA-bsafe Tcl extension";
-    maintainers = [ lib.maintainers.agbrooks ];
-    license = lib.licenses.tcltk;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/tclx/default.nix b/pkgs/development/libraries/tclx/default.nix
deleted file mode 100644
index 5e3a73febe9b..000000000000
--- a/pkgs/development/libraries/tclx/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, fetchFromGitHub
-, tcl
-}:
-
-tcl.mkTclDerivation rec {
-  pname = "tclx";
-  version = "8.6.3";
-
-  src = fetchFromGitHub {
-    owner = "flightaware";
-    repo = "tclx";
-    rev = "v${version}";
-    hash = "sha256-bzLF6qOF9o24joWnGR7B4S+Doj7zv9iTh/mo50iFbUs=";
-  };
-
-  # required in order for tclx to properly detect tclx.tcl at runtime
-  postInstall = let
-    majorMinorVersion = lib.versions.majorMinor version;
-  in ''
-    ln -s $prefix/lib/tclx${majorMinorVersion} $prefix/lib/tclx${majorMinorVersion}/tclx${majorMinorVersion}
-  '';
-
-  meta = {
-    homepage = "https://github.com/flightaware/tclx";
-    description = "Tcl extensions";
-    license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [ kovirobi fgaz ];
-  };
-}
diff --git a/pkgs/development/libraries/tix/default.nix b/pkgs/development/libraries/tix/default.nix
deleted file mode 100644
index 67cee0140de0..000000000000
--- a/pkgs/development/libraries/tix/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, fetchurl
-, fetchpatch
-, tcl
-, tk
-}:
-
-tcl.mkTclDerivation {
-  version = "8.4.3";
-  pname = "tix";
-  src = fetchurl {
-     url = "mirror://sourceforge/tix/tix/8.4.3/Tix8.4.3-src.tar.gz";
-     sha256 = "1jq3dkyk9mqkj4cg7mdk5r0cclqsby9l2b7wrysi0zk5yw7h8bsn";
-  };
-  patches = [
-  (fetchpatch {
-    name = "tix-8.4.3-tcl8.5.patch";
-    url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-tcltk/tix/files/tix-8.4.3-tcl8.5.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
-    sha256 = "0wzqmcxxq0rqpnjgxz10spw92yhfygnlwv0h8pcx2ycnqiljz6vj";
-    })
-    # Remove duplicated definition of XLowerWindow
-    ./duplicated-xlowerwindow.patch
-    # Fix incompatible function pointer conversions and implicit definition of `panic`.
-    # `panic` is just `Tcl_Panic`, but it is not defined on Darwin due to a conflict with `mach/mach.h`.
-    ./fix-clang16.patch
-  ] ++ lib.optional (tcl.release == "8.6")
-  (fetchpatch {
-    name = "tix-8.4.3-tcl8.6.patch";
-    url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-tcltk/tix/files/tix-8.4.3-tcl8.6.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
-    sha256 = "1jaz0l22xj7x1k4rb9ia6i1psnbwk4pblgq4gfvya7gg7fbb7r36";
-    })
-  ;
-  buildInputs = [ tk ];
-  # the configure script expects to find the location of the sources of
-  # tcl and tk in {tcl,tk}Config.sh
-  # In fact, it only needs some private headers. We copy them in
-  # the private_headers folders and trick the configure script into believing
-  # the sources are here.
-  preConfigure = ''
-    mkdir -p private_headers/generic
-    < ${tcl}/lib/tclConfig.sh sed "s@TCL_SRC_DIR=.*@TCL_SRC_DIR=private_headers@" > tclConfig.sh
-    < ${tk}/lib/tkConfig.sh sed "s@TK_SRC_DIR=.*@TK_SRC_DIR=private_headers@" > tkConfig.sh
-    for i in ${tcl}/include/* ${tk.dev}/include/*; do
-      ln -s $i private_headers/generic;
-    done;
-    '';
-  addTclConfigureFlags = false;
-  configureFlags = [
-    "--with-tclconfig=."
-    "--with-tkinclude=${tk.dev}/include"
-    "--with-tkconfig=."
-    "--libdir=\${prefix}/lib"
-  ];
-
-  meta = with lib; {
-    description = "Widget library for Tcl/Tk";
-    homepage    = "https://tix.sourceforge.net/";
-    platforms   = platforms.all;
-    license     = with licenses; [
-      bsd2 # tix
-      gpl2 # patches from portage
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/tix/duplicated-xlowerwindow.patch b/pkgs/development/libraries/tix/duplicated-xlowerwindow.patch
deleted file mode 100644
index 0ea888749a2f..000000000000
--- a/pkgs/development/libraries/tix/duplicated-xlowerwindow.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-This is duplicated code from Tk.
-It causes errors during build since XLowerWindow is not only a function but also "defined" in tkIntXlibDecls.h.
-
-See
-https://github.com/tcltk/tk/blob/71dcaddc69769cbd3e2c4b5edb5810f974579527/generic/tkIntXlibDecls.h#L396
-and
-https://github.com/tcltk/tk/blob/71dcaddc69769cbd3e2c4b5edb5810f974579527/generic/tkIntXlibDecls.h#L1487
-
---- a/unix/tixUnixWm.c	2005-03-25 13:15:53.000000000 -0700
-+++ b/unix/tixUnixWm.c	2021-03-20 07:31:52.000000000 -0700
-@@ -24,38 +24,3 @@
- {
-     return TCL_OK;
- }
--
--#ifdef MAC_OSX_TK
--#include "tkInt.h"
--/*
-- *----------------------------------------------------------------------
-- *
-- * XLowerWindow --
-- *
-- *	Change the stacking order of a window.
-- *
-- * Results:
-- *	None.
-- *
-- * Side effects:
-- *	Changes the stacking order of the specified window.
-- *
-- *----------------------------------------------------------------------
-- */
--
--int 
--XLowerWindow(
--    Display* display,		/* Display. */
--    Window window)		/* Window. */
--{
--    TkWindow *winPtr = *((TkWindow **) window);
--    
--    display->request++;
--    if (Tk_IsTopLevel(winPtr) && !Tk_IsEmbedded(winPtr)) {
--	TkWmRestackToplevel(winPtr, Below, NULL);
--    } else {
--    	/* TODO: this should generate damage */
--    }
--    return 0;
--}
--#endif
diff --git a/pkgs/development/libraries/tix/fix-clang16.patch b/pkgs/development/libraries/tix/fix-clang16.patch
deleted file mode 100644
index f5d8a5337de0..000000000000
--- a/pkgs/development/libraries/tix/fix-clang16.patch
+++ /dev/null
@@ -1,215 +0,0 @@
-diff -ur a/generic/tixDItem.c b/generic/tixDItem.c
---- a/generic/tixDItem.c	2004-03-27 19:44:56.000000000 -0700
-+++ b/generic/tixDItem.c	2023-07-11 14:49:51.583894242 -0600
-@@ -30,7 +30,7 @@
- 		Tcl_Interp *interp, Tk_Window tkwin, CONST84 char *value,
- 		char *widRec, int offset));
- 
--static char *DItemPrintProc _ANSI_ARGS_((
-+static const char *DItemPrintProc _ANSI_ARGS_((
- 		ClientData clientData, Tk_Window tkwin, char *widRec,
- 		int offset, Tcl_FreeProc **freeProcPtr));
- 
-@@ -548,7 +548,7 @@
-     return TCL_OK;
- }
- 
--static char *DItemPrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
-+static const char *DItemPrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
-     ClientData clientData;
-     Tk_Window tkwin;
-     char *widRec;
-diff -ur a/generic/tixDiStyle.c b/generic/tixDiStyle.c
---- a/generic/tixDiStyle.c	2004-03-27 19:44:56.000000000 -0700
-+++ b/generic/tixDiStyle.c	2023-07-11 15:02:45.245210252 -0600
-@@ -31,7 +31,7 @@
- static int   		DItemStyleParseProc _ANSI_ARGS_((ClientData clientData,
- 			    Tcl_Interp *interp, Tk_Window tkwin,
- 			    CONST84 char *value,char *widRec, int offset));
--static char *		DItemStylePrintProc _ANSI_ARGS_((
-+static const char *		DItemStylePrintProc _ANSI_ARGS_((
- 			    ClientData clientData, Tk_Window tkwin, 
- 			    char *widRec, int offset,
- 			    Tcl_FreeProc **freeProcPtr));
-@@ -785,7 +785,7 @@
- 
-     hashPtr = Tcl_CreateHashEntry(&stylePtr->base.items, (char*)iPtr, &isNew);
-     if (!isNew) {
--	panic("DItem is already associated with style");
-+	Tcl_Panic("DItem is already associated with style");
-     } else {
- 	Tcl_SetHashValue(hashPtr, (char*)iPtr);
-     }
-@@ -801,7 +801,7 @@
- 
-     hashPtr = Tcl_FindHashEntry(&stylePtr->base.items, (char*)iPtr);
-     if (hashPtr == NULL) {
--	panic("DItem is not associated with style");
-+	Tcl_Panic("DItem is not associated with style");
-     }
-     Tcl_DeleteHashEntry(hashPtr);
-     stylePtr->base.refCount--;
-@@ -998,7 +998,7 @@
-     return TCL_ERROR;
- }
- 
--static char *DItemStylePrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
-+static const char *DItemStylePrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
-     ClientData clientData;
-     Tk_Window tkwin;
-     char *widRec;
-diff -ur a/generic/tixForm.c b/generic/tixForm.c
---- a/generic/tixForm.c	2004-03-27 19:44:56.000000000 -0700
-+++ b/generic/tixForm.c	2023-07-11 14:53:45.695753419 -0600
-@@ -802,7 +802,7 @@
-      * Now set all the client's geometry
-      */
-     if (PlaceAllClients(masterPtr) != TCL_OK) {
--	panic("circular dependency");
-+	Tcl_Panic("circular dependency");
-     }
- 
-     for (clientPtr = masterPtr->client; clientPtr; clientPtr=clientPtr->next) {
-diff -ur a/generic/tixGrData.c b/generic/tixGrData.c
---- a/generic/tixGrData.c	2004-03-27 19:44:56.000000000 -0700
-+++ b/generic/tixGrData.c	2023-07-11 14:54:19.644741199 -0600
-@@ -296,7 +296,7 @@
- 	Tcl_DeleteHashEntry(cy);
-     }
-     else {
--	panic("Inconsistent grid dataset: (%d,%d) : %x %x", x, y, cx, cy);
-+	Tcl_Panic("Inconsistent grid dataset: (%d,%d) : %x %x", x, y, cx, cy);
-     }
- 
-     return 1;
-diff -ur a/generic/tixGrid.c b/generic/tixGrid.c
---- a/generic/tixGrid.c	2008-02-27 21:10:43.000000000 -0700
-+++ b/generic/tixGrid.c	2023-07-11 14:53:59.283841038 -0600
-@@ -831,7 +831,7 @@
- 	 * All mapped windows should have been unmapped when the
- 	 * the entries were deleted
- 	 */
--	panic("tixGrid: mappedWindows not NULL");
-+	Tcl_Panic("tixGrid: mappedWindows not NULL");
-     }
- 
-     Tk_FreeOptions(configSpecs, (char *) wPtr, wPtr->dispData.display, 0);
-diff -ur a/generic/tixHList.c b/generic/tixHList.c
---- a/generic/tixHList.c	2008-02-27 21:05:29.000000000 -0700
-+++ b/generic/tixHList.c	2023-07-11 14:55:20.699375202 -0600
-@@ -2036,7 +2036,7 @@
- 	    break;
- 	}
- 	if (wPtr->headerWin != NULL) {
--	    panic("HList: header subwindow deleted illegally\n");
-+	    Tcl_Panic("HList: header subwindow deleted illegally\n");
- 	}
- #endif
- 	break;
-@@ -2117,7 +2117,7 @@
- 	 * All mapped windows should have been unmapped when the
- 	 * the entries were deleted
- 	 */
--	panic("tixHList: mappedWindows not NULL");
-+	Tcl_Panic("tixHList: mappedWindows not NULL");
-     }
-     if (wPtr->headerWin) {
- 	wPtr->headerWin = NULL;
-diff -ur a/generic/tixImgCmp.c b/generic/tixImgCmp.c
---- a/generic/tixImgCmp.c	2008-02-27 21:05:29.000000000 -0700
-+++ b/generic/tixImgCmp.c	2023-07-11 14:59:16.429640785 -0600
-@@ -142,8 +142,8 @@
-  * The type record for bitmap images:
-  */
- static int		ImgCmpCreate _ANSI_ARGS_((Tcl_Interp *interp,
--			    char *name, int argc, Tcl_Obj *CONST objv[],
--			    Tk_ImageType *typePtr, Tk_ImageMaster master,
-+			    const char *name, int argc, Tcl_Obj *CONST objv[],
-+			    const Tk_ImageType *typePtr, Tk_ImageMaster master,
- 			    ClientData *clientDataPtr));
- static ClientData	ImgCmpGet _ANSI_ARGS_((Tk_Window tkwin,
- 			    ClientData clientData));
-@@ -378,11 +378,11 @@
- ImgCmpCreate(interp, name, argc, objv, typePtr, master, clientDataPtr)
-     Tcl_Interp *interp;		/* Interpreter for application containing
- 				 * image. */
--    char *name;			/* Name to use for image. */
-+    const char *name;		/* Name to use for image. */
-     int argc;			/* Number of arguments. */
-     Tcl_Obj *CONST objv[];	/* Argument strings for options (doesn't
- 				 * include image name or type). */
--    Tk_ImageType *typePtr;	/* Pointer to our type record (not used). */
-+    const Tk_ImageType *typePtr;/* Pointer to our type record (not used). */
-     Tk_ImageMaster master;	/* Token for image, to be used by us in
- 				 * later callbacks. */
-     ClientData *clientDataPtr;	/* Store manager's token for image here;
-diff -ur a/generic/tixImgXpm.c b/generic/tixImgXpm.c
---- a/generic/tixImgXpm.c	2023-07-11 15:01:05.887387236 -0600
-+++ b/generic/tixImgXpm.c	2023-07-11 15:00:37.209042328 -0600
-@@ -22,8 +22,8 @@
-  */
- 
- static int		ImgXpmCreate _ANSI_ARGS_((Tcl_Interp *interp,
--			    char *name, int argc, Tcl_Obj *CONST objv[],
--			    Tk_ImageType *typePtr, Tk_ImageMaster master,
-+			    const char *name, int argc, Tcl_Obj *CONST objv[],
-+			    const Tk_ImageType *typePtr, Tk_ImageMaster master,
- 			    ClientData *clientDataPtr));
- static ClientData	ImgXpmGet _ANSI_ARGS_((Tk_Window tkwin,
- 			    ClientData clientData));
-@@ -115,11 +115,11 @@
- ImgXpmCreate(interp, name, argc, objv, typePtr, master, clientDataPtr)
-     Tcl_Interp *interp;		/* Interpreter for application containing
- 				 * image. */
--    char *name;			/* Name to use for image. */
-+    const char *name;		/* Name to use for image. */
-     int argc;			/* Number of arguments. */
-     Tcl_Obj *CONST objv[];	/* Argument strings for options (doesn't
- 				 * include image name or type). */
--    Tk_ImageType *typePtr;	/* Pointer to our type record (not used). */
-+    const Tk_ImageType *typePtr;/* Pointer to our type record (not used). */
-     Tk_ImageMaster master;	/* Token for image, to be used by us in
- 				 * later callbacks. */
-     ClientData *clientDataPtr;	/* Store manager's token for image here;
-@@ -1213,7 +1213,7 @@
-     PixmapMaster *masterPtr = (PixmapMaster *) masterData;
- 
-     if (masterPtr->instancePtr != NULL) {
--	panic("tried to delete pixmap image when instances still exist");
-+	Tcl_Panic("tried to delete pixmap image when instances still exist");
-     }
-     masterPtr->tkMaster = NULL;
-     if (masterPtr->imageCmd != NULL) {
-diff -ur a/generic/tixTList.c b/generic/tixTList.c
---- a/generic/tixTList.c	2008-02-27 21:05:29.000000000 -0700
-+++ b/generic/tixTList.c	2023-07-11 14:55:35.960761327 -0600
-@@ -1208,7 +1208,7 @@
- 	    sprintf(buff, "%d", i);
- 	    Tcl_AppendResult(interp, buff, NULL);
- 	} else {
--	    panic("TList list entry is invalid");
-+	    Tcl_Panic("TList list entry is invalid");
- 	}
-     } else {
- 	Tcl_ResetResult(interp);
-diff -ur a/generic/tixUtils.c b/generic/tixUtils.c
---- a/generic/tixUtils.c	2008-02-27 21:29:17.000000000 -0700
-+++ b/generic/tixUtils.c	2023-07-11 15:01:43.718202631 -0600
-@@ -24,7 +24,7 @@
- static int	ReliefParseProc(ClientData clientData,
- 	Tcl_Interp *interp, Tk_Window tkwin, CONST84 char *value,
- 	char *widRec, int offset);
--static char *	ReliefPrintProc(ClientData clientData,
-+static const char *	ReliefPrintProc(ClientData clientData,
- 	Tk_Window tkwin, char *widRec, int offset,
- 	Tix_FreeProc **freeProcPtr);
- 
-@@ -637,7 +637,7 @@
-     return TCL_ERROR;
- }
- 
--static char *
-+static const char *
- ReliefPrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
-     ClientData clientData;
-     Tk_Window tkwin;
diff --git a/pkgs/development/libraries/tkimg/default.nix b/pkgs/development/libraries/tkimg/default.nix
deleted file mode 100644
index f058585d3ad9..000000000000
--- a/pkgs/development/libraries/tkimg/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, lib, fetchsvn, tcl, tcllib, tk, xorg, darwin }:
-
-tcl.mkTclDerivation rec {
-  pname = "tkimg";
-  version = "623";
-
-  src = fetchsvn {
-    url = "svn://svn.code.sf.net/p/tkimg/code/trunk";
-    rev = version;
-    sha256 = "sha256-6GlkqYxXmMGjiJTZS2fQNVSimcKc1BZ/lvzvtkhty+o=";
-  };
-
-  configureFlags = [
-    "--with-tcl=${tcl}/lib"
-    "--with-tk=${tk}/lib"
-    "--with-tkinclude=${tk.dev}/include"
-  ];
-
-  buildInputs = [ xorg.libX11 tcllib ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    Cocoa
-  ]);
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/tkimg/";
-    description = "Img package adds several image formats to Tcl/Tk";
-    maintainers = with lib.maintainers; [ matthewcroughan ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/wapp/default.nix b/pkgs/development/libraries/wapp/default.nix
deleted file mode 100644
index 9543b49af3b9..000000000000
--- a/pkgs/development/libraries/wapp/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, fetchurl, tcl }:
-
-tcl.mkTclDerivation {
-  pname = "wapp";
-  version = "0-unstable-2024-05-23";
-
-  src = fetchurl {
-    url = "https://wapp.tcl-lang.org/home/raw/98f23b2160bafc41f34be8e5d8ec414c53d33412eb2f724a07f2476eaf04ac6f?at=wapp.tcl";
-    hash = "sha256-A+Ml5h5C+OMoDQtAoB9lHgYEK1A7qHExT3p46PHRTYg=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/wapp
-    cp $src $out/lib/wapp/wapp.tcl
-    cat <<EOF > $out/lib/wapp/pkgIndex.tcl
-    package ifneeded wapp 1.0 [list source [file join \$dir wapp.tcl]]
-    EOF
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://wapp.tcl-lang.org/home/doc/trunk/README.md";
-    description = "Framework for writing web applications in Tcl";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ nat-418 ];
-  };
-}
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d17cf9941491..708192d930ca 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -474,7 +474,7 @@ let
     RMySQL = with pkgs; [ zlib libmysqlclient openssl.dev ];
     RNetCDF = with pkgs; [ netcdf udunits ];
     RODBC = [ pkgs.libiodbc ];
-    rpanel = [ pkgs.bwidget ];
+    rpanel = [ pkgs.tclPackages.bwidget ];
     Rpoppler = [ pkgs.poppler ];
     RPostgres = with pkgs; [ postgresql ];
     RPostgreSQL = with pkgs; [ postgresql postgresql ];
@@ -1460,9 +1460,9 @@ let
 
     rpanel = old.rpanel.overrideAttrs (attrs: {
       preConfigure = ''
-        export TCLLIBPATH="${pkgs.bwidget}/lib/bwidget${pkgs.bwidget.version}"
+        export TCLLIBPATH="${pkgs.tclPackages.bwidget}/lib/bwidget${pkgs.tclPackages.bwidget.version}"
       '';
-      TCLLIBPATH = "${pkgs.bwidget}/lib/bwidget${pkgs.bwidget.version}";
+      TCLLIBPATH = "${pkgs.tclPackages.bwidget}/lib/bwidget${pkgs.tclPackages.bwidget.version}";
     });
 
     networkscaleup = old.networkscaleup.overrideAttrs (attrs: {
diff --git a/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix b/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix
new file mode 100644
index 000000000000..161324f9e6e0
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix
@@ -0,0 +1,27 @@
+{ lib, fetchurl, mkTclDerivation, tk }:
+
+mkTclDerivation rec {
+  pname = "bwidget";
+  version = "1.10.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
+    sha256 = "sha256-61sCvsua+Iv3SldHhd4eMpzzCjZ5EVMJOnkRT6xRw60=";
+  };
+
+  dontBuild = true;
+  propagatedBuildInputs = [ tk ];
+
+  installPhase = ''
+    mkdir -p "$out/lib/bwidget${version}"
+    cp -R *.tcl lang images "$out/lib/bwidget${version}"
+  '';
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/tcllib";
+    description = "High-level widget set for Tcl/Tk";
+    maintainers = with lib.maintainers; [ agbrooks ];
+    license = lib.licenses.tcltk;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/0004-enable-cross-compilation.patch b/pkgs/development/tcl-modules/by-name/ex/expect/0004-enable-cross-compilation.patch
new file mode 100644
index 000000000000..c09623d292b2
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/0004-enable-cross-compilation.patch
@@ -0,0 +1,295 @@
+From: Andrew Ruder <andrew.ruder@elecsyscorp.com>
+Subject: [PATCH] enable cross compilation for expect
+
+This patch was created by running ./configure on a modern Linux machine
+and inserting the results into the cross compilation section of
+each AC_MSG_CHECKING that bombed out with an error.
+
+Signed-off-by: Andrew Ruder <andrew.ruder@elecsyscorp.com>
+
+--
+
+The original patch, and description above, is originally from
+https://github.com/buildroot/buildroot/blob/master/package/expect/0001-enable-cross-compilation.patch
+
+This patch has been further modified to not hard-code Linux assumptions.
+
+---
+
+Index: expect-5.45/configure.in
+===================================================================
+--- expect-5.45.orig/configure.in	2013-11-14 07:59:58.732100595 -0600
++++ expect-5.45/configure.in	2013-11-14 07:59:58.732100595 -0600
+@@ -6,10 +6,12 @@
+ AC_INIT([expect],[5.45.4])
+ 
+ TEA_INIT([3.9])
+ 
+ AC_CONFIG_AUX_DIR(tclconfig)
++
++AC_LANG([C])
+ 
+ #--------------------------------------------------------------------
+ # Configure script for package 'Expect'.
+ # TEA compliant.
+ #--------------------------------------------------------------------
+@@ -465,26 +467,20 @@
+ # Some systems only define WNOHANG if _POSIX_SOURCE is defined
+ # The following merely tests that sys/wait.h can be included
+ # and if so that WNOHANG is not defined.  The only place I've
+ # seen this is ISC.
+ AC_MSG_CHECKING([if WNOHANG requires _POSIX_SOURCE])
+-AC_TRY_RUN([
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
+ #include <sys/wait.h>
+-int
+-main() {
+ #ifndef WNOHANG
+-	return 0;
+-#else
+-	return 1;
++#  error "WNOHANG requires _POSIX_SOURCE to be defined"
+ #endif
+-}],
++]])],
+ 	AC_MSG_RESULT(yes)
+ 	AC_DEFINE(WNOHANG_REQUIRES_POSIX_SOURCE)
+ ,
+ 	AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+ AC_MSG_CHECKING([if any value exists for WNOHANG])
+ rm -rf wnohang
+ AC_TRY_RUN([
+@@ -504,11 +501,12 @@
+ 	rm -f wnohang
+ ,
+ 	AC_MSG_RESULT(no)
+ 	AC_DEFINE(WNOHANG_BACKUP_VALUE, 1)
+ ,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
++	AC_MSG_RESULT(yes)
++	AC_DEFINE(WNOHANG_BACKUP_VALUE, 1)
+ )
+ 
+ #
+ # check how signals work
+ #
+@@ -572,11 +570,11 @@
+ }],
+ 	AC_MSG_RESULT(yes)
+ 	AC_DEFINE(REARM_SIG)
+ ,
+ 	AC_MSG_RESULT(no)
+-, AC_MSG_WARN([Expect can't be cross compiled])
++, AC_MSG_RESULT(no)
+ )
+ 
+ # HPUX7 has trouble with the big cat so split it
+ # Owen Rees <rtor@ansa.co.uk> 29Mar93 
+ SEDDEFS="${SEDDEFS}CONFEOF
+@@ -710,25 +708,19 @@
+     AC_DEFINE(POSIX)
+ fi
+ 
+ # first check for the pure bsd
+ AC_MSG_CHECKING([for struct sgttyb])
+-AC_TRY_RUN([
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
+ #include <sgtty.h>
+-int
+-main()
+-{
+-  struct sgttyb tmp;
+-  return 0;
+-}],
++static struct sgttyb tmp;
++]])],
+         AC_MSG_RESULT(yes)
+         AC_DEFINE(HAVE_SGTTYB)
+         PTY_TYPE=sgttyb
+ ,
+         AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+ # mach systems have include files for unimplemented features
+ # so avoid doing following test on those systems
+ if test $mach -eq 0 ; then
+@@ -735,116 +728,88 @@
+   # next check for the older style ttys
+   # note that if we detect termio.h (only), we still set PTY_TYPE=termios
+   # since that just controls which of pty_XXXX.c file is use and
+   # pty_termios.c is set up to handle pty_termio.
+   AC_MSG_CHECKING([for struct termio])
+-  AC_TRY_RUN([#include <termio.h>
+-  int
+-  main()
+-  {
+-    struct termio tmp;
+-    return 0;
+-  }],
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
++#include <termio.h>
++static struct termio tmp;
++]])],
+         AC_DEFINE(HAVE_TERMIO)
+         PTY_TYPE=termios
+         AC_MSG_RESULT(yes)
+ ,
+         AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+   # now check for the new style ttys (not yet posix)
+   AC_MSG_CHECKING([for struct termios])
+-  AC_TRY_RUN([
+-  /* including termios.h on Solaris 5.6 fails unless inttypes.h included */
+-#  ifdef HAVE_INTTYPES_H
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
++/* including termios.h on Solaris 5.6 fails unless inttypes.h included */
++#ifdef HAVE_INTTYPES_H
+ #  include <inttypes.h>
+-#  endif
+-#  include <termios.h>
+-  int
+-  main()
+-  {
+-    struct termios tmp;
+-    return 0;
+-  }],
++#endif
++#include <termios.h>
++static struct termios tmp;
++]])],
+         AC_DEFINE(HAVE_TERMIOS)
+         PTY_TYPE=termios
+         AC_MSG_RESULT(yes)
+   ,
+         AC_MSG_RESULT(no)
+-  ,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+   )
+ fi
+ 
+ AC_MSG_CHECKING([if TCGETS or TCGETA in termios.h])
+-AC_TRY_RUN([
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
+ /* including termios.h on Solaris 5.6 fails unless inttypes.h included */
+ #ifdef HAVE_INTTYPES_H
+-#include <inttypes.h>
++#  include <inttypes.h>
+ #endif
+ #include <termios.h>
+-int
+-main() {
+-#if defined(TCGETS) || defined(TCGETA)
+-	return 0;
+-#else
+-	return 1;
++#
++#if !(defined(TCGETS) || defined(TCGETA))
++#  error "missing both of TCGETS and TCGETA"
+ #endif
+-}],
++]])],
+ 	AC_DEFINE(HAVE_TCGETS_OR_TCGETA_IN_TERMIOS_H)
+ 	AC_MSG_RESULT(yes)
+ ,
+ 	AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+ AC_MSG_CHECKING([if TIOCGWINSZ in termios.h])
+-AC_TRY_RUN([
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
+ /* including termios.h on Solaris 5.6 fails unless inttypes.h included */
+ #ifdef HAVE_INTTYPES_H
+-#include <inttypes.h>
++#  include <inttypes.h>
+ #endif
+ #include <termios.h>
+-int
+-main() {
+-#ifdef TIOCGWINSZ
+-	return 0;
+-#else
+-	return 1;
++
++#ifndef TIOCGWINSZ
++#  error "missing TIOCGWINSZ"
+ #endif
+-}],
++]])],
+ 	AC_DEFINE(HAVE_TIOCGWINSZ_IN_TERMIOS_H)
+ 	AC_MSG_RESULT(yes)
+ ,
+ 	AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+ # finally check for Cray style ttys
+ AC_MSG_CHECKING([for Cray-style ptys])
+ SETUID=":"
+-AC_TRY_RUN([
+-int
+-main(){
+-#ifdef CRAY
+-	return 0;
+-#else
+-	return 1;
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
++#ifndef CRAY
++#  error "CRAY is not defined"
+ #endif
+-}
+-],
++]])],
+ 	PTY_TYPE=unicos
+ 	SETUID="chmod u+s"
+ 	AC_MSG_RESULT(yes)
+ ,
+ 	AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+ #
+ # Check for select and/or poll. If both exist, we prefer select.
+ # if neither exists, define SIMPLE_EVENT.
+@@ -873,26 +842,24 @@
+ 
+ #
+ # check for timezones
+ #
+ AC_MSG_CHECKING([for SV-style timezone])
+-AC_TRY_RUN([
++AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
+ extern char *tzname[2];
+ extern int daylight;
+ int
+ main()
+ {
+   int *x = &daylight;
+   char **y = tzname;
+ 
+   return 0;
+-}],
++}]])],
+ 	AC_DEFINE(HAVE_SV_TIMEZONE)
+ 	AC_MSG_RESULT(yes),
+ 	AC_MSG_RESULT(no)
+-,
+-	AC_MSG_ERROR([Expect can't be cross compiled])
+ )
+ 
+ 
+ # Following comment stolen from Tcl's configure.in:
+ #   Note:  in the following variable, it's important to use the absolute
+
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/fix-build-time-run-tcl.patch b/pkgs/development/tcl-modules/by-name/ex/expect/fix-build-time-run-tcl.patch
new file mode 100644
index 000000000000..8edc4bea39d6
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/fix-build-time-run-tcl.patch
@@ -0,0 +1,11 @@
+--- a/Makefile.in	2022-09-07 21:46:37.090519258 +0200
++++ b/Makefile.in	2022-09-07 21:46:21.462592279 +0200
+@@ -380,7 +380,7 @@
+ 	cp $(DIST_ROOT)/$(PKG_DIR).tar.gz $(top_builddir)
+ 
+ $(SCRIPTS):
+-	$(TCLSH) $(srcdir)/fixline1 $(SHORT_BINDIR) < $(srcdir)/example/$@ > $@
++	@tcl@ $(srcdir)/fixline1 $(SHORT_BINDIR) < $(srcdir)/example/$@ > $@
+ 
+ ## We cannot use TCL_LIBS below (after TCL_LIB_SPEC) because its
+ ## expansion references the contents of LIBS, which contains linker
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/fix-darwin-bsd-clang16.patch b/pkgs/development/tcl-modules/by-name/ex/expect/fix-darwin-bsd-clang16.patch
new file mode 100644
index 000000000000..a0e11a5f9d6b
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/fix-darwin-bsd-clang16.patch
@@ -0,0 +1,36 @@
+diff -ur a/exp_win.c b/exp_win.c
+--- a/exp_win.c	2018-02-02 14:15:52.000000000 -0500
++++ b/exp_win.c	2023-10-10 07:47:33.082690432 -0400
+@@ -39,7 +39,8 @@
+ /* Sigh.  On AIX 2.3, termios.h exists but does not define TIOCGWINSZ */
+ /* Instead, it has to come from ioctl.h.  However, As I said above, this */
+ /* can't be cavalierly included on all machines, even when it exists. */
+-#if defined(HAVE_TERMIOS) && !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H)
++/* Darwin also has termios.h, but it requires ioctl.h for `ioctl`. */
++#if defined(HAVE_TERMIOS) && (defined(__APPLE__) || !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H))
+ #  include <sys/ioctl.h>
+ #endif
+ 
+diff -ur d/pty_termios.c c/pty_termios.c
+--- d/pty_termios.c	2023-10-10 07:59:23.244452442 -0400
++++ c/pty_termios.c	2023-10-10 08:00:35.303231582 -0400
+@@ -7,7 +7,18 @@
+ 
+ */
+ 
+-#include <pty.h> /* openpty */
++/* openpty */
++#if defined(__APPLE__)
++#  include <util.h>
++#elif defined(__FreeBSD__)
++#  include <sys/types.h>
++#  include <sys/ioctl.h>
++#  include <termios.h>
++#  include <libutil.h>
++#else /* pty.h is Linux-specific */
++#  include <pty.h>
++#endif
++
+ #include <stdio.h>
+ #include <signal.h>
+ 
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/freebsd-unversioned.patch b/pkgs/development/tcl-modules/by-name/ex/expect/freebsd-unversioned.patch
new file mode 100644
index 000000000000..345fa4f6277f
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/freebsd-unversioned.patch
@@ -0,0 +1,14 @@
+--- expect5.45.4/tclconfig/tcl.m4.orig	2024-05-29 11:24:56.150656190 -0700
++++ expect5.45.4/tclconfig/tcl.m4	2024-05-29 11:25:22.850790934 -0700
+@@ -1643,11 +1643,6 @@
+ 		LIBS=`echo $LIBS | sed s/-pthread//`
+ 		CFLAGS="$CFLAGS $PTHREAD_CFLAGS"
+ 		LDFLAGS="$LDFLAGS $PTHREAD_LIBS"])
+-	    # Version numbers are dot-stripped by system policy.
+-	    TCL_TRIM_DOTS=`echo ${VERSION} | tr -d .`
+-	    UNSHARED_LIB_SUFFIX='${TCL_TRIM_DOTS}.a'
+-	    SHARED_LIB_SUFFIX='${TCL_TRIM_DOTS}\$\{DBGX\}.so.1'
+-	    TCL_LIB_VERSIONS_OK=nodots
+ 	    ;;
+ 	Darwin-*)
+ 	    CFLAGS_OPTIMIZE="-Os"
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
new file mode 100644
index 000000000000..e1ddab04bfbe
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
@@ -0,0 +1,63 @@
+{ lib, stdenv, buildPackages, fetchurl, tcl, makeWrapper, autoreconfHook, fetchpatch, substituteAll }:
+
+tcl.mkTclDerivation rec {
+  pname = "expect";
+  version = "5.45.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/expect/Expect/${version}/expect${version}.tar.gz";
+    hash = "sha256-Safag7C92fRtBKBN7sGcd2e7mjI+QMR4H4nK92C5LDQ=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-build-time-run-tcl.patch;
+      tcl = "${buildPackages.tcl}/bin/tclsh";
+    })
+    # The following patches fix compilation with clang 15+
+    (fetchpatch {
+      url = "https://sourceforge.net/p/expect/patches/24/attachment/0001-Add-prototype-to-function-definitions.patch";
+      hash = "sha256-X2Vv6VVM3KjmBHo2ukVWe5YTVXRmqe//Kw2kr73OpZs=";
+    })
+    (fetchpatch {
+      url = "https://sourceforge.net/p/expect/patches/_discuss/thread/b813ca9895/6759/attachment/expect-configure-c99.patch";
+      hash = "sha256-PxQQ9roWgVXUoCMxkXEgu+it26ES/JuzHF6oML/nk54=";
+    })
+    ./0004-enable-cross-compilation.patch
+    # Include `sys/ioctl.h` and `util.h` on Darwin, which are required for `ioctl` and `openpty`.
+    # Include `termios.h` on FreeBSD for `openpty`
+    ./fix-darwin-bsd-clang16.patch
+    # Remove some code which causes it to link against a file that does not exist at build time on native FreeBSD
+    ./freebsd-unversioned.patch
+  ];
+
+  postPatch = ''
+    sed -i "s,/bin/stty,$(type -p stty),g" configure.in
+  '';
+
+  nativeBuildInputs = [ autoreconfHook makeWrapper ];
+
+  strictDeps = true;
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  postInstall = ''
+    tclWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ tcl ]})
+    ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${version})"}
+  '';
+
+  outputs = [ "out" "dev" ];
+
+  meta = with lib; {
+    description = "Tool for automating interactive applications";
+    homepage = "https://expect.sourceforge.net/";
+    license = licenses.publicDomain;
+    platforms = platforms.unix;
+    mainProgram = "expect";
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix b/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix
new file mode 100644
index 000000000000..7b1397ac1bb8
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, mkTclDerivation, fetchurl, writeText, tcl }:
+
+mkTclDerivation rec {
+  pname = "incrtcl";
+  version = "4.2.3";
+
+  src = fetchurl {
+    url    = "mirror://sourceforge/incrtcl/%5BIncr%20Tcl_Tk%5D-source/3.4/itcl${version}.tar.gz";
+    sha256 = "sha256-idOs2GXP3ZY7ECtF+K9hg5REyK6sQ0qk+666gUQPjCY=";
+  };
+
+  enableParallelBuilding = true;
+
+  patchPhase = ''
+    substituteInPlace configure --replace "\''${TCL_SRC_DIR}/generic" "${tcl}/include"
+  '';
+
+  postInstall = ''
+    rmdir $out/bin
+    mv $out/lib/itcl${version}/* $out/lib
+    ln -s libitcl${version}${stdenv.hostPlatform.extensions.sharedLibrary} \
+      $out/lib/libitcl${lib.versions.major version}${stdenv.hostPlatform.extensions.sharedLibrary}
+    rmdir $out/lib/itcl${version}
+  '';
+
+  setupHook = writeText "setup-hook.sh" ''
+    export ITCL_LIBRARY=@out@/lib
+  '';
+
+  outputs = [ "out" "dev" "man" ];
+
+  meta = with lib; {
+    homepage    = "https://incrtcl.sourceforge.net/";
+    description = "Object Oriented Enhancements for Tcl/Tk";
+    license     = licenses.tcltk;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix b/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix
new file mode 100644
index 000000000000..aefefa8c3ceb
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchurl, mkTclDerivation, tk, incrtcl }:
+
+mkTclDerivation rec {
+  pname = "itk-tcl";
+  version = "4.1.0";
+
+  src = fetchurl {
+    url    = "mirror://sourceforge/incrtcl/%5BIncr%20Tcl_Tk%5D-source/3.4/itk${version}.tar.gz";
+    sha256 = "1iy964jfgsfnc1agk1w6bbm44x18ily8d4wmr7cc9z9f4acn2r6s";
+  };
+
+  buildInputs = [ tk incrtcl ];
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-tk=${tk}/lib"
+    "--with-itcl=${incrtcl}/lib"
+    "--with-tkinclude=${tk.dev}/include"
+  ];
+
+  postInstall = ''
+    rmdir $out/bin
+    mv $out/lib/itk${version}/* $out/lib
+    ln -s libitk${version}${stdenv.hostPlatform.extensions.sharedLibrary} \
+      $out/lib/libitk${lib.versions.major version}${stdenv.hostPlatform.extensions.sharedLibrary}
+    rmdir $out/lib/itk${version}
+  '';
+
+  outputs = [ "out" "dev" "man" ];
+
+  meta = with lib; {
+    homepage    = "https://incrtcl.sourceforge.net/";
+    description = "Mega-widget toolkit for incr Tk";
+    license     = licenses.tcltk;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix b/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix
new file mode 100644
index 000000000000..5281f40a78e8
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix
@@ -0,0 +1,32 @@
+{ lib, fetchFromGitHub, mkTclDerivation, tcllib }:
+
+mkTclDerivation rec {
+  pname = "mustache-tcl";
+  version = "1.1.3.4";
+
+  src = fetchFromGitHub {
+    owner = "ianka";
+    repo = "mustache.tcl";
+    rev = "v${version}";
+    sha256 = "sha256-apM57LEZ0Y9hXcEPWrKYOoTVtP5QSqiaQrjTHQc3pc4=";
+  };
+
+  buildInputs = [
+    tcllib
+  ];
+
+  unpackPhase = ''
+    mkdir -p $out/lib/mustache-tcl
+    cp $src/mustache.tcl $out/lib/mustache-tcl/mustache.tcl
+    cp $src/pkgIndex.tcl $out/lib/mustache-tcl/pkgIndex.tcl
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ianka/mustache.tcl";
+    description = "Tcl implementation of the mustache templating language";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ nat-418 ];
+  };
+}
+
diff --git a/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix b/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix
new file mode 100644
index 000000000000..07d059c042d3
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+}:
+
+mkTclDerivation rec {
+  pname = "pdf4tcl";
+  version = "0.9.4";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/pdf4tcl/pdf4tcl${lib.replaceStrings [ "." ] [ "" ] version}.tar.gz";
+    hash = "sha256-lmSt0UQDfUef8S7zevAvvbeWB/vd6jLbKz7Y5A7xJm4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/pdf4tcl
+    cp -r * $out/lib/pdf4tcl/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tcl package for generating PDF files";
+    homepage = "https://pdf4tcl.sourceforge.net/";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
new file mode 100644
index 000000000000..49d23ddd9a72
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, mkTclDerivation, tclx }:
+
+mkTclDerivation rec {
+  pname = "tcl-fcgi";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "mpcjanssen";
+    repo = "tcl-fcgi";
+    rev = "62452dbf3177ba9458fbb42457834ca77bdf5a82";
+    sha256 = "sha256-RLuV4ARmGWCJTmhs7DbMWENQGj3d5ZXWb821WrgG0qA=";
+  };
+
+  buildInputs = [
+    tclx
+  ];
+
+  unpackPhase = ''
+    mkdir -p $out/lib/tcl-fcgi
+    cp -r $src/tcl-src/* $out/lib/tcl-fcgi/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/mpcjanssen/tcl-fcgi";
+    description = "Tcl interface for the FastCGI protocol";
+    license = licenses.bsd2;
+    platforms = tclx.meta.platforms;
+    maintainers = with maintainers; [ nat-418 ];
+  };
+}
+
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
new file mode 100644
index 000000000000..9e967de825bc
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+  curl,
+}:
+
+mkTclDerivation rec {
+  pname = "tclcurl";
+  version = "7.22.1";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "tclcurl-fa";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XQuP+SiqvGX3ckBShUxsGBADjV3QdvYpU4hW6LMbMMQ=";
+  };
+
+  buildInputs = [ curl ];
+
+  # Uses curl-config
+  strictDeps = false;
+
+  makeFlags = [ "LDFLAGS=-lcurl" ];
+
+  meta = {
+    description = "Curl support in Tcl";
+    homepage = "https://github.com/flightaware/tclcurl-fa";
+    changelog = "https://github.com/flightaware/tclcurl-fa/blob/master/ChangeLog.txt";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
new file mode 100644
index 000000000000..8ec83df8b6ed
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchzip
+, mkTclDerivation
+, critcl
+, withCritcl ? true
+}:
+
+mkTclDerivation rec {
+  pname = "tcllib";
+  version = "1.21";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
+    hash = "sha256-p8thpRpC+9k/LvbBFaSOIpDXuhMlEWhs0qbrjtKcTzQ=";
+  };
+
+  nativeBuildInputs = lib.optional withCritcl critcl;
+
+  buildFlags = [ "all" ] ++ lib.optional withCritcl "critcl";
+
+  meta = {
+    homepage = "https://core.tcl-lang.org/tcllib/";
+    description = "Tcl-only library of standard routines for Tcl";
+    license = lib.licenses.tcltk;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
new file mode 100644
index 000000000000..ad688ec56de4
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  graphicsmagick,
+  tk,
+}:
+
+mkTclDerivation rec {
+  pname = "tclmagick";
+  version = "1.3.43";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${version}.tar.xz";
+    hash = "sha256-CpZztiBF0HqH4XWIAyE9IbZVpBcgrDzyASv47wTneQ0=";
+  };
+
+  sourceRoot = src.name + "/TclMagick";
+
+  buildInputs = [
+    graphicsmagick
+    tk
+  ];
+
+  configureFlags = [
+    "--with-tk=${lib.getLib tk}/lib"
+    "--with-tkinclude=${lib.getDev tk}/include"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tcl and Tk Interfaces to GraphicsMagick and ImageMagick";
+    homepage = "http://www.graphicsmagick.org/TclMagick/doc/";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
new file mode 100644
index 000000000000..62880ee5323a
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv
+, fetchFromGitHub
+, automake
+, autoconf
+, libtool
+, readline
+, mkTclDerivation
+, tk
+}:
+
+mkTclDerivation rec {
+  pname = "tclreadline";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "tclreadline";
+    rev = "v${version}";
+    sha256 = "sha256-rB2bR0yu/ZFf/WOgo1LeLmciaQA42/LulnqSczmzea8=";
+  };
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+    libtool
+  ];
+  buildInputs = [
+    readline
+    tk
+  ];
+
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+
+  configureFlags = [
+    "--enable-tclshrl"
+    "--enable-wishrl"
+    "--with-tk=${tk}/lib"
+    "--with-readline-includes=${readline.dev}/include/readline"
+    "--with-libtool=${libtool}"
+  ];
+
+  # The provided makefile leaves a wrong reference to /build/ in RPATH,
+  # so we fix it after checking that everything is also present in $out
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    needed_libraries=$(ls .libs | grep '\.\(so\|la\)$')
+    for lib in $needed_libraries; do
+      if ! ls $out/lib | grep "$lib"; then
+        echo "$lib was not installed correctly"
+        exit 1
+      fi
+    done
+    for executable in $out/bin/{wishrl,tclshrl}; do
+      patchelf --set-rpath \
+        "$(patchelf --print-rpath "$executable" | sed "s@$builddir/.libs@$out/lib@")" \
+        "$executable"
+    done
+  '';
+
+  meta = with lib; {
+    description = "GNU readline for interactive tcl shells";
+    homepage = "https://github.com/flightaware/tclreadline";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
new file mode 100644
index 000000000000..cb32bf4a7ba8
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
@@ -0,0 +1,25 @@
+{ lib, fetchurl, mkTclDerivation, openssl }:
+
+mkTclDerivation rec {
+  pname = "tcltls";
+  version = "1.7.22";
+
+  src = fetchurl {
+    url = "https://core.tcl-lang.org/tcltls/uv/tcltls-${version}.tar.gz";
+    sha256 = "sha256-6E4reideyCxKqp0bH5eG2+Q1jIFekXU5/+f2Z/9Lw7Q=";
+  };
+
+  buildInputs = [ openssl ];
+
+  configureFlags = [
+    "--with-ssl-dir=${openssl.dev}"
+  ];
+
+  meta = {
+    homepage = "https://core.tcl-lang.org/tcltls/index";
+    description = "OpenSSL / RSA-bsafe Tcl extension";
+    maintainers = [ lib.maintainers.agbrooks ];
+    license = lib.licenses.tcltk;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix
new file mode 100644
index 000000000000..073a93432fda
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchfossil,
+}:
+
+mkTclDerivation rec {
+  pname = "tcludp";
+  version = "1.0.11";
+
+  src = fetchfossil {
+    url = "https://core.tcl-lang.org/tcludp";
+    rev = "ver_" + lib.replaceStrings [ "." ] [ "_" ] version;
+    hash = "sha256-PckGwUqL2r5KJEet8sS4U504G63flX84EkQEkQdMifY=";
+  };
+
+  # Add missing pkgIndex.tcl.in
+  postPatch = ''
+    test ! -e pkgIndex.tcl.in
+    cat > pkgIndex.tcl.in <<EOF
+    package ifneeded @PACKAGE_NAME@ @PACKAGE_VERSION@ \
+    [list load [file join $dir @PKG_LIB_FILE@] @PACKAGE_NAME@]
+    EOF
+  '';
+
+  # Some tests fail because of the sandbox.
+  # However, tcltest always returns exit code 0, so this always succeeds.
+  # https://wuhrr.wordpress.com/2013/09/13/tcltest-part-9-provides-exit-code/
+  doInstallCheck = true;
+
+  installCheckTarget = "test";
+
+  meta = {
+    description = "UDP socket support for Tcl";
+    homepage = "https://core.tcl-lang.org/tcludp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
new file mode 100644
index 000000000000..0fde102cc2a7
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+}:
+
+mkTclDerivation {
+  pname = "tclvfs";
+  version = "1.4-unstable-2023-11-23";
+
+  src = fetchzip {
+    url = "https://core.tcl-lang.org/tclvfs/tarball/8cdab08997fe82d8/tclvfs-8cdab08997fe82d8.tar.gz";
+    hash = "sha256-DzZ4Puwscbr0KarMyEKeah7jDJy7cfKNBbBSh0boaUw=";
+  };
+
+  meta = {
+    description = "Tcl extension that exposes Tcl's Virtual File System (VFS) subsystem to the script level";
+    homepage = "https://core.tcl.tk/tclvfs";
+    license = lib.licenses.tcltk;
+    longDescription = ''
+      The TclVfs project aims to provide an extension to the Tcl language which
+      allows Virtual Filesystems to be built using Tcl scripts only. It is also
+      a repository of such Tcl-implemented filesystems (metakit, zip, ftp, tar,
+      http, webdav, namespace, url)
+    '';
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
new file mode 100644
index 000000000000..8ed3bb6f5931
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, mkTclDerivation
+}:
+
+mkTclDerivation rec {
+  pname = "tclx";
+  version = "8.6.3";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "tclx";
+    rev = "v${version}";
+    hash = "sha256-bzLF6qOF9o24joWnGR7B4S+Doj7zv9iTh/mo50iFbUs=";
+  };
+
+  # required in order for tclx to properly detect tclx.tcl at runtime
+  postInstall = let
+    majorMinorVersion = lib.versions.majorMinor version;
+  in ''
+    ln -s $prefix/lib/tclx${majorMinorVersion} $prefix/lib/tclx${majorMinorVersion}/tclx${majorMinorVersion}
+  '';
+
+  meta = {
+    homepage = "https://github.com/flightaware/tclx";
+    description = "Tcl extensions";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ kovirobi fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
new file mode 100644
index 000000000000..38ac7acfbcf0
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  expat,
+  gumbo,
+  pkg-config,
+}:
+
+mkTclDerivation rec {
+  pname = "tdom";
+  version = "0.9.5";
+
+  src = fetchzip {
+    url = "http://tdom.org/downloads/tdom-${version}-src.tgz";
+    hash = "sha256-WjXIVnz+1Z59fQHMHXzQaIRRwfiBHMTBq/p2alGF+Po=";
+  };
+
+  buildInputs = [
+    expat
+    gumbo
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  configureFlags = [
+    "--enable-html5"
+    "--with-expat=${lib.getDev expat}"
+  ];
+
+  doInstallCheck = true;
+  installCheckTarget = "test";
+
+  meta = {
+    description = "XML / DOM / XPath / XSLT / HTML / JSON implementation for Tcl";
+    homepage = "http://www.tdom.org";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/ti/tix/duplicated-xlowerwindow.patch b/pkgs/development/tcl-modules/by-name/ti/tix/duplicated-xlowerwindow.patch
new file mode 100644
index 000000000000..0ea888749a2f
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ti/tix/duplicated-xlowerwindow.patch
@@ -0,0 +1,49 @@
+This is duplicated code from Tk.
+It causes errors during build since XLowerWindow is not only a function but also "defined" in tkIntXlibDecls.h.
+
+See
+https://github.com/tcltk/tk/blob/71dcaddc69769cbd3e2c4b5edb5810f974579527/generic/tkIntXlibDecls.h#L396
+and
+https://github.com/tcltk/tk/blob/71dcaddc69769cbd3e2c4b5edb5810f974579527/generic/tkIntXlibDecls.h#L1487
+
+--- a/unix/tixUnixWm.c	2005-03-25 13:15:53.000000000 -0700
++++ b/unix/tixUnixWm.c	2021-03-20 07:31:52.000000000 -0700
+@@ -24,38 +24,3 @@
+ {
+     return TCL_OK;
+ }
+-
+-#ifdef MAC_OSX_TK
+-#include "tkInt.h"
+-/*
+- *----------------------------------------------------------------------
+- *
+- * XLowerWindow --
+- *
+- *	Change the stacking order of a window.
+- *
+- * Results:
+- *	None.
+- *
+- * Side effects:
+- *	Changes the stacking order of the specified window.
+- *
+- *----------------------------------------------------------------------
+- */
+-
+-int 
+-XLowerWindow(
+-    Display* display,		/* Display. */
+-    Window window)		/* Window. */
+-{
+-    TkWindow *winPtr = *((TkWindow **) window);
+-    
+-    display->request++;
+-    if (Tk_IsTopLevel(winPtr) && !Tk_IsEmbedded(winPtr)) {
+-	TkWmRestackToplevel(winPtr, Below, NULL);
+-    } else {
+-    	/* TODO: this should generate damage */
+-    }
+-    return 0;
+-}
+-#endif
diff --git a/pkgs/development/tcl-modules/by-name/ti/tix/fix-clang16.patch b/pkgs/development/tcl-modules/by-name/ti/tix/fix-clang16.patch
new file mode 100644
index 000000000000..f5d8a5337de0
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ti/tix/fix-clang16.patch
@@ -0,0 +1,215 @@
+diff -ur a/generic/tixDItem.c b/generic/tixDItem.c
+--- a/generic/tixDItem.c	2004-03-27 19:44:56.000000000 -0700
++++ b/generic/tixDItem.c	2023-07-11 14:49:51.583894242 -0600
+@@ -30,7 +30,7 @@
+ 		Tcl_Interp *interp, Tk_Window tkwin, CONST84 char *value,
+ 		char *widRec, int offset));
+ 
+-static char *DItemPrintProc _ANSI_ARGS_((
++static const char *DItemPrintProc _ANSI_ARGS_((
+ 		ClientData clientData, Tk_Window tkwin, char *widRec,
+ 		int offset, Tcl_FreeProc **freeProcPtr));
+ 
+@@ -548,7 +548,7 @@
+     return TCL_OK;
+ }
+ 
+-static char *DItemPrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
++static const char *DItemPrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
+     ClientData clientData;
+     Tk_Window tkwin;
+     char *widRec;
+diff -ur a/generic/tixDiStyle.c b/generic/tixDiStyle.c
+--- a/generic/tixDiStyle.c	2004-03-27 19:44:56.000000000 -0700
++++ b/generic/tixDiStyle.c	2023-07-11 15:02:45.245210252 -0600
+@@ -31,7 +31,7 @@
+ static int   		DItemStyleParseProc _ANSI_ARGS_((ClientData clientData,
+ 			    Tcl_Interp *interp, Tk_Window tkwin,
+ 			    CONST84 char *value,char *widRec, int offset));
+-static char *		DItemStylePrintProc _ANSI_ARGS_((
++static const char *		DItemStylePrintProc _ANSI_ARGS_((
+ 			    ClientData clientData, Tk_Window tkwin, 
+ 			    char *widRec, int offset,
+ 			    Tcl_FreeProc **freeProcPtr));
+@@ -785,7 +785,7 @@
+ 
+     hashPtr = Tcl_CreateHashEntry(&stylePtr->base.items, (char*)iPtr, &isNew);
+     if (!isNew) {
+-	panic("DItem is already associated with style");
++	Tcl_Panic("DItem is already associated with style");
+     } else {
+ 	Tcl_SetHashValue(hashPtr, (char*)iPtr);
+     }
+@@ -801,7 +801,7 @@
+ 
+     hashPtr = Tcl_FindHashEntry(&stylePtr->base.items, (char*)iPtr);
+     if (hashPtr == NULL) {
+-	panic("DItem is not associated with style");
++	Tcl_Panic("DItem is not associated with style");
+     }
+     Tcl_DeleteHashEntry(hashPtr);
+     stylePtr->base.refCount--;
+@@ -998,7 +998,7 @@
+     return TCL_ERROR;
+ }
+ 
+-static char *DItemStylePrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
++static const char *DItemStylePrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
+     ClientData clientData;
+     Tk_Window tkwin;
+     char *widRec;
+diff -ur a/generic/tixForm.c b/generic/tixForm.c
+--- a/generic/tixForm.c	2004-03-27 19:44:56.000000000 -0700
++++ b/generic/tixForm.c	2023-07-11 14:53:45.695753419 -0600
+@@ -802,7 +802,7 @@
+      * Now set all the client's geometry
+      */
+     if (PlaceAllClients(masterPtr) != TCL_OK) {
+-	panic("circular dependency");
++	Tcl_Panic("circular dependency");
+     }
+ 
+     for (clientPtr = masterPtr->client; clientPtr; clientPtr=clientPtr->next) {
+diff -ur a/generic/tixGrData.c b/generic/tixGrData.c
+--- a/generic/tixGrData.c	2004-03-27 19:44:56.000000000 -0700
++++ b/generic/tixGrData.c	2023-07-11 14:54:19.644741199 -0600
+@@ -296,7 +296,7 @@
+ 	Tcl_DeleteHashEntry(cy);
+     }
+     else {
+-	panic("Inconsistent grid dataset: (%d,%d) : %x %x", x, y, cx, cy);
++	Tcl_Panic("Inconsistent grid dataset: (%d,%d) : %x %x", x, y, cx, cy);
+     }
+ 
+     return 1;
+diff -ur a/generic/tixGrid.c b/generic/tixGrid.c
+--- a/generic/tixGrid.c	2008-02-27 21:10:43.000000000 -0700
++++ b/generic/tixGrid.c	2023-07-11 14:53:59.283841038 -0600
+@@ -831,7 +831,7 @@
+ 	 * All mapped windows should have been unmapped when the
+ 	 * the entries were deleted
+ 	 */
+-	panic("tixGrid: mappedWindows not NULL");
++	Tcl_Panic("tixGrid: mappedWindows not NULL");
+     }
+ 
+     Tk_FreeOptions(configSpecs, (char *) wPtr, wPtr->dispData.display, 0);
+diff -ur a/generic/tixHList.c b/generic/tixHList.c
+--- a/generic/tixHList.c	2008-02-27 21:05:29.000000000 -0700
++++ b/generic/tixHList.c	2023-07-11 14:55:20.699375202 -0600
+@@ -2036,7 +2036,7 @@
+ 	    break;
+ 	}
+ 	if (wPtr->headerWin != NULL) {
+-	    panic("HList: header subwindow deleted illegally\n");
++	    Tcl_Panic("HList: header subwindow deleted illegally\n");
+ 	}
+ #endif
+ 	break;
+@@ -2117,7 +2117,7 @@
+ 	 * All mapped windows should have been unmapped when the
+ 	 * the entries were deleted
+ 	 */
+-	panic("tixHList: mappedWindows not NULL");
++	Tcl_Panic("tixHList: mappedWindows not NULL");
+     }
+     if (wPtr->headerWin) {
+ 	wPtr->headerWin = NULL;
+diff -ur a/generic/tixImgCmp.c b/generic/tixImgCmp.c
+--- a/generic/tixImgCmp.c	2008-02-27 21:05:29.000000000 -0700
++++ b/generic/tixImgCmp.c	2023-07-11 14:59:16.429640785 -0600
+@@ -142,8 +142,8 @@
+  * The type record for bitmap images:
+  */
+ static int		ImgCmpCreate _ANSI_ARGS_((Tcl_Interp *interp,
+-			    char *name, int argc, Tcl_Obj *CONST objv[],
+-			    Tk_ImageType *typePtr, Tk_ImageMaster master,
++			    const char *name, int argc, Tcl_Obj *CONST objv[],
++			    const Tk_ImageType *typePtr, Tk_ImageMaster master,
+ 			    ClientData *clientDataPtr));
+ static ClientData	ImgCmpGet _ANSI_ARGS_((Tk_Window tkwin,
+ 			    ClientData clientData));
+@@ -378,11 +378,11 @@
+ ImgCmpCreate(interp, name, argc, objv, typePtr, master, clientDataPtr)
+     Tcl_Interp *interp;		/* Interpreter for application containing
+ 				 * image. */
+-    char *name;			/* Name to use for image. */
++    const char *name;		/* Name to use for image. */
+     int argc;			/* Number of arguments. */
+     Tcl_Obj *CONST objv[];	/* Argument strings for options (doesn't
+ 				 * include image name or type). */
+-    Tk_ImageType *typePtr;	/* Pointer to our type record (not used). */
++    const Tk_ImageType *typePtr;/* Pointer to our type record (not used). */
+     Tk_ImageMaster master;	/* Token for image, to be used by us in
+ 				 * later callbacks. */
+     ClientData *clientDataPtr;	/* Store manager's token for image here;
+diff -ur a/generic/tixImgXpm.c b/generic/tixImgXpm.c
+--- a/generic/tixImgXpm.c	2023-07-11 15:01:05.887387236 -0600
++++ b/generic/tixImgXpm.c	2023-07-11 15:00:37.209042328 -0600
+@@ -22,8 +22,8 @@
+  */
+ 
+ static int		ImgXpmCreate _ANSI_ARGS_((Tcl_Interp *interp,
+-			    char *name, int argc, Tcl_Obj *CONST objv[],
+-			    Tk_ImageType *typePtr, Tk_ImageMaster master,
++			    const char *name, int argc, Tcl_Obj *CONST objv[],
++			    const Tk_ImageType *typePtr, Tk_ImageMaster master,
+ 			    ClientData *clientDataPtr));
+ static ClientData	ImgXpmGet _ANSI_ARGS_((Tk_Window tkwin,
+ 			    ClientData clientData));
+@@ -115,11 +115,11 @@
+ ImgXpmCreate(interp, name, argc, objv, typePtr, master, clientDataPtr)
+     Tcl_Interp *interp;		/* Interpreter for application containing
+ 				 * image. */
+-    char *name;			/* Name to use for image. */
++    const char *name;		/* Name to use for image. */
+     int argc;			/* Number of arguments. */
+     Tcl_Obj *CONST objv[];	/* Argument strings for options (doesn't
+ 				 * include image name or type). */
+-    Tk_ImageType *typePtr;	/* Pointer to our type record (not used). */
++    const Tk_ImageType *typePtr;/* Pointer to our type record (not used). */
+     Tk_ImageMaster master;	/* Token for image, to be used by us in
+ 				 * later callbacks. */
+     ClientData *clientDataPtr;	/* Store manager's token for image here;
+@@ -1213,7 +1213,7 @@
+     PixmapMaster *masterPtr = (PixmapMaster *) masterData;
+ 
+     if (masterPtr->instancePtr != NULL) {
+-	panic("tried to delete pixmap image when instances still exist");
++	Tcl_Panic("tried to delete pixmap image when instances still exist");
+     }
+     masterPtr->tkMaster = NULL;
+     if (masterPtr->imageCmd != NULL) {
+diff -ur a/generic/tixTList.c b/generic/tixTList.c
+--- a/generic/tixTList.c	2008-02-27 21:05:29.000000000 -0700
++++ b/generic/tixTList.c	2023-07-11 14:55:35.960761327 -0600
+@@ -1208,7 +1208,7 @@
+ 	    sprintf(buff, "%d", i);
+ 	    Tcl_AppendResult(interp, buff, NULL);
+ 	} else {
+-	    panic("TList list entry is invalid");
++	    Tcl_Panic("TList list entry is invalid");
+ 	}
+     } else {
+ 	Tcl_ResetResult(interp);
+diff -ur a/generic/tixUtils.c b/generic/tixUtils.c
+--- a/generic/tixUtils.c	2008-02-27 21:29:17.000000000 -0700
++++ b/generic/tixUtils.c	2023-07-11 15:01:43.718202631 -0600
+@@ -24,7 +24,7 @@
+ static int	ReliefParseProc(ClientData clientData,
+ 	Tcl_Interp *interp, Tk_Window tkwin, CONST84 char *value,
+ 	char *widRec, int offset);
+-static char *	ReliefPrintProc(ClientData clientData,
++static const char *	ReliefPrintProc(ClientData clientData,
+ 	Tk_Window tkwin, char *widRec, int offset,
+ 	Tix_FreeProc **freeProcPtr);
+ 
+@@ -637,7 +637,7 @@
+     return TCL_ERROR;
+ }
+ 
+-static char *
++static const char *
+ ReliefPrintProc(clientData, tkwin, widRec,offset, freeProcPtr)
+     ClientData clientData;
+     Tk_Window tkwin;
diff --git a/pkgs/development/tcl-modules/by-name/ti/tix/package.nix b/pkgs/development/tcl-modules/by-name/ti/tix/package.nix
new file mode 100644
index 000000000000..67cee0140de0
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ti/tix/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, fetchurl
+, fetchpatch
+, tcl
+, tk
+}:
+
+tcl.mkTclDerivation {
+  version = "8.4.3";
+  pname = "tix";
+  src = fetchurl {
+     url = "mirror://sourceforge/tix/tix/8.4.3/Tix8.4.3-src.tar.gz";
+     sha256 = "1jq3dkyk9mqkj4cg7mdk5r0cclqsby9l2b7wrysi0zk5yw7h8bsn";
+  };
+  patches = [
+  (fetchpatch {
+    name = "tix-8.4.3-tcl8.5.patch";
+    url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-tcltk/tix/files/tix-8.4.3-tcl8.5.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
+    sha256 = "0wzqmcxxq0rqpnjgxz10spw92yhfygnlwv0h8pcx2ycnqiljz6vj";
+    })
+    # Remove duplicated definition of XLowerWindow
+    ./duplicated-xlowerwindow.patch
+    # Fix incompatible function pointer conversions and implicit definition of `panic`.
+    # `panic` is just `Tcl_Panic`, but it is not defined on Darwin due to a conflict with `mach/mach.h`.
+    ./fix-clang16.patch
+  ] ++ lib.optional (tcl.release == "8.6")
+  (fetchpatch {
+    name = "tix-8.4.3-tcl8.6.patch";
+    url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-tcltk/tix/files/tix-8.4.3-tcl8.6.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
+    sha256 = "1jaz0l22xj7x1k4rb9ia6i1psnbwk4pblgq4gfvya7gg7fbb7r36";
+    })
+  ;
+  buildInputs = [ tk ];
+  # the configure script expects to find the location of the sources of
+  # tcl and tk in {tcl,tk}Config.sh
+  # In fact, it only needs some private headers. We copy them in
+  # the private_headers folders and trick the configure script into believing
+  # the sources are here.
+  preConfigure = ''
+    mkdir -p private_headers/generic
+    < ${tcl}/lib/tclConfig.sh sed "s@TCL_SRC_DIR=.*@TCL_SRC_DIR=private_headers@" > tclConfig.sh
+    < ${tk}/lib/tkConfig.sh sed "s@TK_SRC_DIR=.*@TK_SRC_DIR=private_headers@" > tkConfig.sh
+    for i in ${tcl}/include/* ${tk.dev}/include/*; do
+      ln -s $i private_headers/generic;
+    done;
+    '';
+  addTclConfigureFlags = false;
+  configureFlags = [
+    "--with-tclconfig=."
+    "--with-tkinclude=${tk.dev}/include"
+    "--with-tkconfig=."
+    "--libdir=\${prefix}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Widget library for Tcl/Tk";
+    homepage    = "https://tix.sourceforge.net/";
+    platforms   = platforms.all;
+    license     = with licenses; [
+      bsd2 # tix
+      gpl2 # patches from portage
+    ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
new file mode 100644
index 000000000000..f058585d3ad9
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, fetchsvn, tcl, tcllib, tk, xorg, darwin }:
+
+tcl.mkTclDerivation rec {
+  pname = "tkimg";
+  version = "623";
+
+  src = fetchsvn {
+    url = "svn://svn.code.sf.net/p/tkimg/code/trunk";
+    rev = version;
+    sha256 = "sha256-6GlkqYxXmMGjiJTZS2fQNVSimcKc1BZ/lvzvtkhty+o=";
+  };
+
+  configureFlags = [
+    "--with-tcl=${tcl}/lib"
+    "--with-tk=${tk}/lib"
+    "--with-tkinclude=${tk.dev}/include"
+  ];
+
+  buildInputs = [ xorg.libX11 tcllib ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+  ]);
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/tkimg/";
+    description = "Img package adds several image formats to Tcl/Tk";
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix b/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix
new file mode 100644
index 000000000000..fc7e14205f9f
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix
@@ -0,0 +1,32 @@
+{ lib, fetchurl, mkTclDerivation }:
+
+mkTclDerivation {
+  pname = "wapp";
+  version = "0-unstable-2024-05-23";
+
+  src = fetchurl {
+    url = "https://wapp.tcl-lang.org/home/raw/98f23b2160bafc41f34be8e5d8ec414c53d33412eb2f724a07f2476eaf04ac6f?at=wapp.tcl";
+    hash = "sha256-A+Ml5h5C+OMoDQtAoB9lHgYEK1A7qHExT3p46PHRTYg=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/wapp
+    cp $src $out/lib/wapp/wapp.tcl
+    cat <<EOF > $out/lib/wapp/pkgIndex.tcl
+    package ifneeded wapp 1.0 [list source [file join \$dir wapp.tcl]]
+    EOF
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://wapp.tcl-lang.org/home/doc/trunk/README.md";
+    description = "Framework for writing web applications in Tcl";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ nat-418 ];
+  };
+}
diff --git a/pkgs/development/tcl-modules/critcl/default.nix b/pkgs/development/tcl-modules/critcl/default.nix
new file mode 100644
index 000000000000..4dda4292eb64
--- /dev/null
+++ b/pkgs/development/tcl-modules/critcl/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, fetchFromGitHub
+, mkTclDerivation
+, tcl
+, tcllib
+}:
+
+mkTclDerivation rec {
+  pname = "critcl";
+  version = "3.2";
+
+  src = fetchFromGitHub {
+    owner = "andreas-kupries";
+    repo = "critcl";
+    rev = version;
+    hash = "sha256-IxScn9ZTlqD9mG9VJLG+TtplLFhhahOiFhQCjxp22Uk=";
+  };
+
+  buildInputs = [
+    tcl
+    tcllib
+  ];
+
+  dontBuild = true;
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preInstall
+    HOME="$(mktemp -d)" tclsh ./build.tcl test
+    runHook postInstall
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    tclsh ./build.tcl install --prefix $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Easily embed C code in Tcl";
+    homepage = "https://andreas-kupries.github.io/critcl/";
+    license = licenses.tcltk;
+    mainProgram = "critcl";
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/nagelfar/default.nix b/pkgs/development/tools/nagelfar/default.nix
index a40861e0988d..3e379875c4c5 100644
--- a/pkgs/development/tools/nagelfar/default.nix
+++ b/pkgs/development/tools/nagelfar/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchzip, tcl, tcllib, tk, }:
+{ lib, fetchzip, tcl, tclPackages, tk, }:
 
 tcl.mkTclDerivation {
   pname = "nagelfar";
@@ -11,7 +11,7 @@ tcl.mkTclDerivation {
 
   buildInputs = [
     tcl
-    tcllib
+    tclPackages.tcllib
     tk
   ];
 
diff --git a/pkgs/games/tcl2048/default.nix b/pkgs/games/tcl2048/default.nix
index c28c25958038..1435e1ed76e4 100644
--- a/pkgs/games/tcl2048/default.nix
+++ b/pkgs/games/tcl2048/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, tcl, tcllib, runtimeShell }:
+{ lib, fetchurl, tcl, tclPackages, runtimeShell }:
 
 tcl.mkTclDerivation rec {
   pname = "tcl2048";
@@ -9,7 +9,7 @@ tcl.mkTclDerivation rec {
     sha256 = "53f5503efd7f029b2614b0f9b1e3aac6c0342735a3c9b811d74a5135fee3e89e";
   };
 
-  buildInputs = [ tcllib ];
+  buildInputs = [ tclPackages.tcllib ];
   dontUnpack = true;
 
   installPhase = ''
diff --git a/pkgs/tools/misc/expect/0004-enable-cross-compilation.patch b/pkgs/tools/misc/expect/0004-enable-cross-compilation.patch
deleted file mode 100644
index c09623d292b2..000000000000
--- a/pkgs/tools/misc/expect/0004-enable-cross-compilation.patch
+++ /dev/null
@@ -1,295 +0,0 @@
-From: Andrew Ruder <andrew.ruder@elecsyscorp.com>
-Subject: [PATCH] enable cross compilation for expect
-
-This patch was created by running ./configure on a modern Linux machine
-and inserting the results into the cross compilation section of
-each AC_MSG_CHECKING that bombed out with an error.
-
-Signed-off-by: Andrew Ruder <andrew.ruder@elecsyscorp.com>
-
---
-
-The original patch, and description above, is originally from
-https://github.com/buildroot/buildroot/blob/master/package/expect/0001-enable-cross-compilation.patch
-
-This patch has been further modified to not hard-code Linux assumptions.
-
----
-
-Index: expect-5.45/configure.in
-===================================================================
---- expect-5.45.orig/configure.in	2013-11-14 07:59:58.732100595 -0600
-+++ expect-5.45/configure.in	2013-11-14 07:59:58.732100595 -0600
-@@ -6,10 +6,12 @@
- AC_INIT([expect],[5.45.4])
- 
- TEA_INIT([3.9])
- 
- AC_CONFIG_AUX_DIR(tclconfig)
-+
-+AC_LANG([C])
- 
- #--------------------------------------------------------------------
- # Configure script for package 'Expect'.
- # TEA compliant.
- #--------------------------------------------------------------------
-@@ -465,26 +467,20 @@
- # Some systems only define WNOHANG if _POSIX_SOURCE is defined
- # The following merely tests that sys/wait.h can be included
- # and if so that WNOHANG is not defined.  The only place I've
- # seen this is ISC.
- AC_MSG_CHECKING([if WNOHANG requires _POSIX_SOURCE])
--AC_TRY_RUN([
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
- #include <sys/wait.h>
--int
--main() {
- #ifndef WNOHANG
--	return 0;
--#else
--	return 1;
-+#  error "WNOHANG requires _POSIX_SOURCE to be defined"
- #endif
--}],
-+]])],
- 	AC_MSG_RESULT(yes)
- 	AC_DEFINE(WNOHANG_REQUIRES_POSIX_SOURCE)
- ,
- 	AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
- AC_MSG_CHECKING([if any value exists for WNOHANG])
- rm -rf wnohang
- AC_TRY_RUN([
-@@ -504,11 +501,12 @@
- 	rm -f wnohang
- ,
- 	AC_MSG_RESULT(no)
- 	AC_DEFINE(WNOHANG_BACKUP_VALUE, 1)
- ,
--	AC_MSG_ERROR([Expect can't be cross compiled])
-+	AC_MSG_RESULT(yes)
-+	AC_DEFINE(WNOHANG_BACKUP_VALUE, 1)
- )
- 
- #
- # check how signals work
- #
-@@ -572,11 +570,11 @@
- }],
- 	AC_MSG_RESULT(yes)
- 	AC_DEFINE(REARM_SIG)
- ,
- 	AC_MSG_RESULT(no)
--, AC_MSG_WARN([Expect can't be cross compiled])
-+, AC_MSG_RESULT(no)
- )
- 
- # HPUX7 has trouble with the big cat so split it
- # Owen Rees <rtor@ansa.co.uk> 29Mar93 
- SEDDEFS="${SEDDEFS}CONFEOF
-@@ -710,25 +708,19 @@
-     AC_DEFINE(POSIX)
- fi
- 
- # first check for the pure bsd
- AC_MSG_CHECKING([for struct sgttyb])
--AC_TRY_RUN([
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
- #include <sgtty.h>
--int
--main()
--{
--  struct sgttyb tmp;
--  return 0;
--}],
-+static struct sgttyb tmp;
-+]])],
-         AC_MSG_RESULT(yes)
-         AC_DEFINE(HAVE_SGTTYB)
-         PTY_TYPE=sgttyb
- ,
-         AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
- # mach systems have include files for unimplemented features
- # so avoid doing following test on those systems
- if test $mach -eq 0 ; then
-@@ -735,116 +728,88 @@
-   # next check for the older style ttys
-   # note that if we detect termio.h (only), we still set PTY_TYPE=termios
-   # since that just controls which of pty_XXXX.c file is use and
-   # pty_termios.c is set up to handle pty_termio.
-   AC_MSG_CHECKING([for struct termio])
--  AC_TRY_RUN([#include <termio.h>
--  int
--  main()
--  {
--    struct termio tmp;
--    return 0;
--  }],
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
-+#include <termio.h>
-+static struct termio tmp;
-+]])],
-         AC_DEFINE(HAVE_TERMIO)
-         PTY_TYPE=termios
-         AC_MSG_RESULT(yes)
- ,
-         AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
-   # now check for the new style ttys (not yet posix)
-   AC_MSG_CHECKING([for struct termios])
--  AC_TRY_RUN([
--  /* including termios.h on Solaris 5.6 fails unless inttypes.h included */
--#  ifdef HAVE_INTTYPES_H
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
-+/* including termios.h on Solaris 5.6 fails unless inttypes.h included */
-+#ifdef HAVE_INTTYPES_H
- #  include <inttypes.h>
--#  endif
--#  include <termios.h>
--  int
--  main()
--  {
--    struct termios tmp;
--    return 0;
--  }],
-+#endif
-+#include <termios.h>
-+static struct termios tmp;
-+]])],
-         AC_DEFINE(HAVE_TERMIOS)
-         PTY_TYPE=termios
-         AC_MSG_RESULT(yes)
-   ,
-         AC_MSG_RESULT(no)
--  ,
--	AC_MSG_ERROR([Expect can't be cross compiled])
-   )
- fi
- 
- AC_MSG_CHECKING([if TCGETS or TCGETA in termios.h])
--AC_TRY_RUN([
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
- /* including termios.h on Solaris 5.6 fails unless inttypes.h included */
- #ifdef HAVE_INTTYPES_H
--#include <inttypes.h>
-+#  include <inttypes.h>
- #endif
- #include <termios.h>
--int
--main() {
--#if defined(TCGETS) || defined(TCGETA)
--	return 0;
--#else
--	return 1;
-+#
-+#if !(defined(TCGETS) || defined(TCGETA))
-+#  error "missing both of TCGETS and TCGETA"
- #endif
--}],
-+]])],
- 	AC_DEFINE(HAVE_TCGETS_OR_TCGETA_IN_TERMIOS_H)
- 	AC_MSG_RESULT(yes)
- ,
- 	AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
- AC_MSG_CHECKING([if TIOCGWINSZ in termios.h])
--AC_TRY_RUN([
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
- /* including termios.h on Solaris 5.6 fails unless inttypes.h included */
- #ifdef HAVE_INTTYPES_H
--#include <inttypes.h>
-+#  include <inttypes.h>
- #endif
- #include <termios.h>
--int
--main() {
--#ifdef TIOCGWINSZ
--	return 0;
--#else
--	return 1;
-+
-+#ifndef TIOCGWINSZ
-+#  error "missing TIOCGWINSZ"
- #endif
--}],
-+]])],
- 	AC_DEFINE(HAVE_TIOCGWINSZ_IN_TERMIOS_H)
- 	AC_MSG_RESULT(yes)
- ,
- 	AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
- # finally check for Cray style ttys
- AC_MSG_CHECKING([for Cray-style ptys])
- SETUID=":"
--AC_TRY_RUN([
--int
--main(){
--#ifdef CRAY
--	return 0;
--#else
--	return 1;
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
-+#ifndef CRAY
-+#  error "CRAY is not defined"
- #endif
--}
--],
-+]])],
- 	PTY_TYPE=unicos
- 	SETUID="chmod u+s"
- 	AC_MSG_RESULT(yes)
- ,
- 	AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
- #
- # Check for select and/or poll. If both exist, we prefer select.
- # if neither exists, define SIMPLE_EVENT.
-@@ -873,26 +842,24 @@
- 
- #
- # check for timezones
- #
- AC_MSG_CHECKING([for SV-style timezone])
--AC_TRY_RUN([
-+AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
- extern char *tzname[2];
- extern int daylight;
- int
- main()
- {
-   int *x = &daylight;
-   char **y = tzname;
- 
-   return 0;
--}],
-+}]])],
- 	AC_DEFINE(HAVE_SV_TIMEZONE)
- 	AC_MSG_RESULT(yes),
- 	AC_MSG_RESULT(no)
--,
--	AC_MSG_ERROR([Expect can't be cross compiled])
- )
- 
- 
- # Following comment stolen from Tcl's configure.in:
- #   Note:  in the following variable, it's important to use the absolute
-
diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
deleted file mode 100644
index e1ddab04bfbe..000000000000
--- a/pkgs/tools/misc/expect/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib, stdenv, buildPackages, fetchurl, tcl, makeWrapper, autoreconfHook, fetchpatch, substituteAll }:
-
-tcl.mkTclDerivation rec {
-  pname = "expect";
-  version = "5.45.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/expect/Expect/${version}/expect${version}.tar.gz";
-    hash = "sha256-Safag7C92fRtBKBN7sGcd2e7mjI+QMR4H4nK92C5LDQ=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-build-time-run-tcl.patch;
-      tcl = "${buildPackages.tcl}/bin/tclsh";
-    })
-    # The following patches fix compilation with clang 15+
-    (fetchpatch {
-      url = "https://sourceforge.net/p/expect/patches/24/attachment/0001-Add-prototype-to-function-definitions.patch";
-      hash = "sha256-X2Vv6VVM3KjmBHo2ukVWe5YTVXRmqe//Kw2kr73OpZs=";
-    })
-    (fetchpatch {
-      url = "https://sourceforge.net/p/expect/patches/_discuss/thread/b813ca9895/6759/attachment/expect-configure-c99.patch";
-      hash = "sha256-PxQQ9roWgVXUoCMxkXEgu+it26ES/JuzHF6oML/nk54=";
-    })
-    ./0004-enable-cross-compilation.patch
-    # Include `sys/ioctl.h` and `util.h` on Darwin, which are required for `ioctl` and `openpty`.
-    # Include `termios.h` on FreeBSD for `openpty`
-    ./fix-darwin-bsd-clang16.patch
-    # Remove some code which causes it to link against a file that does not exist at build time on native FreeBSD
-    ./freebsd-unversioned.patch
-  ];
-
-  postPatch = ''
-    sed -i "s,/bin/stty,$(type -p stty),g" configure.in
-  '';
-
-  nativeBuildInputs = [ autoreconfHook makeWrapper ];
-
-  strictDeps = true;
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  postInstall = ''
-    tclWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ tcl ]})
-    ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${version})"}
-  '';
-
-  outputs = [ "out" "dev" ];
-
-  meta = with lib; {
-    description = "Tool for automating interactive applications";
-    homepage = "https://expect.sourceforge.net/";
-    license = licenses.publicDomain;
-    platforms = platforms.unix;
-    mainProgram = "expect";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/tools/misc/expect/fix-build-time-run-tcl.patch b/pkgs/tools/misc/expect/fix-build-time-run-tcl.patch
deleted file mode 100644
index 8edc4bea39d6..000000000000
--- a/pkgs/tools/misc/expect/fix-build-time-run-tcl.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Makefile.in	2022-09-07 21:46:37.090519258 +0200
-+++ b/Makefile.in	2022-09-07 21:46:21.462592279 +0200
-@@ -380,7 +380,7 @@
- 	cp $(DIST_ROOT)/$(PKG_DIR).tar.gz $(top_builddir)
- 
- $(SCRIPTS):
--	$(TCLSH) $(srcdir)/fixline1 $(SHORT_BINDIR) < $(srcdir)/example/$@ > $@
-+	@tcl@ $(srcdir)/fixline1 $(SHORT_BINDIR) < $(srcdir)/example/$@ > $@
- 
- ## We cannot use TCL_LIBS below (after TCL_LIB_SPEC) because its
- ## expansion references the contents of LIBS, which contains linker
diff --git a/pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch b/pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch
deleted file mode 100644
index a0e11a5f9d6b..000000000000
--- a/pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff -ur a/exp_win.c b/exp_win.c
---- a/exp_win.c	2018-02-02 14:15:52.000000000 -0500
-+++ b/exp_win.c	2023-10-10 07:47:33.082690432 -0400
-@@ -39,7 +39,8 @@
- /* Sigh.  On AIX 2.3, termios.h exists but does not define TIOCGWINSZ */
- /* Instead, it has to come from ioctl.h.  However, As I said above, this */
- /* can't be cavalierly included on all machines, even when it exists. */
--#if defined(HAVE_TERMIOS) && !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H)
-+/* Darwin also has termios.h, but it requires ioctl.h for `ioctl`. */
-+#if defined(HAVE_TERMIOS) && (defined(__APPLE__) || !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H))
- #  include <sys/ioctl.h>
- #endif
- 
-diff -ur d/pty_termios.c c/pty_termios.c
---- d/pty_termios.c	2023-10-10 07:59:23.244452442 -0400
-+++ c/pty_termios.c	2023-10-10 08:00:35.303231582 -0400
-@@ -7,7 +7,18 @@
- 
- */
- 
--#include <pty.h> /* openpty */
-+/* openpty */
-+#if defined(__APPLE__)
-+#  include <util.h>
-+#elif defined(__FreeBSD__)
-+#  include <sys/types.h>
-+#  include <sys/ioctl.h>
-+#  include <termios.h>
-+#  include <libutil.h>
-+#else /* pty.h is Linux-specific */
-+#  include <pty.h>
-+#endif
-+
- #include <stdio.h>
- #include <signal.h>
- 
diff --git a/pkgs/tools/misc/expect/freebsd-unversioned.patch b/pkgs/tools/misc/expect/freebsd-unversioned.patch
deleted file mode 100644
index 345fa4f6277f..000000000000
--- a/pkgs/tools/misc/expect/freebsd-unversioned.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- expect5.45.4/tclconfig/tcl.m4.orig	2024-05-29 11:24:56.150656190 -0700
-+++ expect5.45.4/tclconfig/tcl.m4	2024-05-29 11:25:22.850790934 -0700
-@@ -1643,11 +1643,6 @@
- 		LIBS=`echo $LIBS | sed s/-pthread//`
- 		CFLAGS="$CFLAGS $PTHREAD_CFLAGS"
- 		LDFLAGS="$LDFLAGS $PTHREAD_LIBS"])
--	    # Version numbers are dot-stripped by system policy.
--	    TCL_TRIM_DOTS=`echo ${VERSION} | tr -d .`
--	    UNSHARED_LIB_SUFFIX='${TCL_TRIM_DOTS}.a'
--	    SHARED_LIB_SUFFIX='${TCL_TRIM_DOTS}\$\{DBGX\}.so.1'
--	    TCL_LIB_VERSIONS_OK=nodots
- 	    ;;
- 	Darwin-*)
- 	    CFLAGS_OPTIMIZE="-Os"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 19a5115d4fea..e08cc87d35c7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -152,6 +152,7 @@ mapAliases {
 
   inherit (libsForQt5.mauiPackages) buho; # added 2022-05-17
   butler = throw "butler was removed because it was broken and abandoned upstream"; # added 2024-06-18
+  bwidget = tclPackages.bwidget; # Added 2024-10-02
   # Shorter names; keep the longer name for back-compat. Added 2023-04-11
   buildFHSUserEnv = buildFHSEnv;
   buildFHSUserEnvChroot = buildFHSEnvChroot;
@@ -220,6 +221,7 @@ mapAliases {
   concurrencykit = throw "'concurrencykit' has been renamed to/replaced by 'libck'"; # Converted to throw 2024-10-17
   containerpilot = throw "'containerpilot' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-09
   crackmapexec = throw "'crackmapexec' has been removed as it was unmaintained. Use 'netexec' instead"; # 2024-08-11
+  critcl = tclPackages.critcl; # Added 2024-10-02
   cups-kyodialog3 = cups-kyodialog; # Added 2022-11-12
   cvs_fast_export = throw "'cvs_fast_export' has been renamed to/replaced by 'cvs-fast-export'"; # Converted to throw 2024-10-17
 
@@ -498,6 +500,7 @@ mapAliases {
   imagemagick7 = throw "'imagemagick7' has been renamed to/replaced by 'imagemagick'"; # Converted to throw 2024-10-17
   imagemagick7_light = throw "'imagemagick7_light' has been renamed to/replaced by 'imagemagick_light'"; # Converted to throw 2024-10-17
   immersed-vr = lib.warn "'immersed-vr' has been renamed to 'immersed'" immersed; # Added 2024-08-11
+  incrtcl = tclPackages.incrtcl; # Added 2024-10-02
   input-utils = throw "The input-utils package was dropped since it was unmaintained."; # Added 2024-06-21
   index-fm = libsForQt5.mauiPackages.index; # added 2022-05-17
   inotifyTools = inotify-tools;
@@ -511,6 +514,7 @@ mapAliases {
   isl_0_11 = throw "isl_0_11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   isl_0_14 = throw "isl_0_14 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   iso-flags-png-320x420 = lib.warn "iso-flags-png-320x420 has been renamed to iso-flags-png-320x240" iso-flags-png-320x240; # Added 2024-07-17
+  itktcl = tclPackages.itktcl; # Added 2024-10-02
 
   ### J ###
 
@@ -761,6 +765,7 @@ mapAliases {
   mpg321 = throw "'mpg321' has been removed due to it being unmaintained by upstream. Consider using mpg123 instead."; # Added 2024-05-10
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
   mupdf_1_17 = throw "'mupdf_1_17' has been removed due to being outdated and insecure. Consider using 'mupdf' instead."; # Added 2024-08-22
+  mustache-tcl = tclPackages.mustache-tcl; # Added 2024-10-02
   mutt-with-sidebar = mutt; # Added 2022-09-17
   mysql-client = hiPrio mariadb.client;
   mysql = throw "'mysql' has been renamed to/replaced by 'mariadb'"; # Converted to throw 2024-10-17
@@ -881,6 +886,7 @@ mapAliases {
   patchelfStable = patchelf; # Added 2024-01-25
   pcsctools = pcsc-tools; # Added 2023-12-07
   pcsxr = throw "pcsxr was removed as it has been abandoned for over a decade; please use DuckStation, Mednafen, or the RetroArch PCSX ReARMed core"; # Added 2024-08-20
+  pdf4tcl = tclPackages.pdf4tcl; # Added 2024-10-02
   peach = asouldocs; # Added 2022-08-28
   percona-server_innovation = lib.warn "Percona upstream has decided to skip all Innovation releases of MySQL and only release LTS versions." percona-server; # Added 2024-10-13
   percona-server_lts = percona-server; # Added 2024-10-13
@@ -1118,7 +1124,16 @@ mapAliases {
   taplo-cli = taplo; # Added 2022-07-30
   taplo-lsp = taplo; # Added 2022-07-30
   taro = taproot-assets; # Added 2023-07-04
+  tcl-fcgi = tclPackages.tcl-fcgi; # Added 2024-10-02
+  tclcurl = tclPackages.tclcurl; # Added 2024-10-02
+  tcllib = tclPackages.tcllib; # Added 2024-10-02
+  tclmagick = tclPackages.tclmagick; # Added 2024-10-02
+  tcltls = tclPackages.tcltls; # Added 2024-10-02
+  tcludp = tclPackages.tcludp; # Added 2024-10-02
+  tclvfs = tclPackages.tclvfs; # Added 2024-10-02
+  tclx = tclPackages.tclx; # Added 2024-10-02
   tdesktop = telegram-desktop; # Added 2023-04-07
+  tdom = tclPackages.tdom; # Added 2024-10-02
   teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
   teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
@@ -1135,7 +1150,9 @@ mapAliases {
   invalidateFetcherByDrvHash = testers.invalidateFetcherByDrvHash; # Added 2022-05-05
   timescale-prometheus = throw "'timescale-prometheus' has been renamed to/replaced by 'promscale'"; # Converted to throw 2024-10-17
   tightvnc = throw "'tightvnc' has been removed as the version 1.3 is not maintained upstream anymore and is insecure"; # Added 2024-08-22
+  tix = tclPackages.tix; # Added 2024-10-02
   tkcvs = tkrev; # Added 2022-03-07
+  tkimg = tclPackages.tkimg; # Added 2024-10-02
   toil = throw "toil was removed as it was broken and requires obsolete versions of libraries"; # Added 2024-09-22
   tokodon = plasma5Packages.tokodon;
   tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
@@ -1213,6 +1230,7 @@ mapAliases {
   ### W ###
   wakatime = wakatime-cli; # 2024-05-30
   wal_e = throw "wal_e was removed as it is unmaintained upstream and depends on the removed boto package; upstream recommends using wal-g or pgbackrest"; # Added 2024-09-22
+  wapp = tclPackages.wapp; # Added 2024-10-02
   wayfireApplications-unwrapped = throw ''
     'wayfireApplications-unwrapped.wayfire' has been renamed to/replaced by 'wayfire'
     'wayfireApplications-unwrapped.wayfirePlugins' has been renamed to/replaced by 'wayfirePlugins'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4810843c9a53..7a673405d40d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7399,7 +7399,7 @@ with pkgs;
 
   extundelete = callPackage ../tools/filesystems/extundelete { };
 
-  expect = callPackage ../tools/misc/expect { };
+  expect = tclPackages.expect;
 
   expected-lite = callPackage ../development/libraries/expected-lite { };
 
@@ -14440,10 +14440,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  critcl = callPackage ../development/compilers/critcl {
-    tcllib = tcllib.override { withCritcl = false; };
-  };
-
   inherit (darwin.apple_sdk_11_0.callPackage ../development/compilers/crystal { })
     crystal_1_2
     crystal_1_7
@@ -16629,7 +16625,7 @@ with pkgs;
   # We don't need versioned package sets thanks to the tcl stubs mechanism
   tclPackages = recurseIntoAttrs (callPackage ./tcl-packages.nix {});
 
-  tclreadline = callPackage ../development/interpreters/tclreadline { };
+  tclreadline = tclPackages.tclreadline;
 
   eltclsh = callPackage ../development/tools/eltclsh { };
 
@@ -18998,8 +18994,6 @@ with pkgs;
 
   bulletml = callPackage ../development/libraries/bulletml { };
 
-  bwidget = callPackage ../development/libraries/bwidget { };
-
   bzrtp = callPackage ../development/libraries/bzrtp { };
 
   c-ares = callPackage ../development/libraries/c-ares { };
@@ -20275,9 +20269,6 @@ with pkgs;
 
   ijs = callPackage ../development/libraries/ijs { };
 
-  itktcl  = callPackage ../development/libraries/itktcl { };
-  incrtcl = callPackage ../development/libraries/incrtcl { };
-
   indicator-application-gtk2 = callPackage ../development/libraries/indicator-application/gtk2.nix { };
   indicator-application-gtk3 = callPackage ../development/libraries/indicator-application/gtk3.nix { };
 
@@ -23216,14 +23207,6 @@ with pkgs;
 
   tclap_1_4 = callPackage ../development/libraries/tclap/1.4.nix { };
 
-  tcllib = callPackage ../development/libraries/tcllib { };
-
-  tcltls = callPackage ../development/libraries/tcltls { };
-
-  tclx = callPackage ../development/libraries/tclx { };
-
-  tcl-fcgi = callPackage ../development/libraries/tcl-fcgi { };
-
   tdb = callPackage ../development/libraries/tdb { };
 
   tdlib = callPackage ../development/libraries/tdlib { };
@@ -23272,16 +23255,12 @@ with pkgs;
 
   tivodecode = callPackage ../applications/video/tivodecode { };
 
-  tix = callPackage ../development/libraries/tix { };
-
   tk = tk-8_6;
 
   tk-9_0 = callPackage ../development/libraries/tk/9.0.nix { tcl = tcl-9_0; };
   tk-8_6 = callPackage ../development/libraries/tk/8.6.nix { };
   tk-8_5 = callPackage ../development/libraries/tk/8.5.nix { tcl = tcl-8_5; };
 
-  tkimg = callPackage ../development/libraries/tkimg { };
-
   tkrzw = callPackage ../development/libraries/tkrzw { };
 
   tl-expected = callPackage ../development/libraries/tl-expected { };
@@ -23451,8 +23430,6 @@ with pkgs;
 
   wangle = darwin.apple_sdk_11_0.callPackage ../development/libraries/wangle { };
 
-  wapp = callPackage ../development/libraries/wapp { };
-
   wavpack = callPackage ../development/libraries/wavpack { };
 
   wayland = darwin.apple_sdk_11_0.callPackage ../development/libraries/wayland { };
@@ -27316,8 +27293,6 @@ with pkgs;
 
   mustache-spec = callPackage ../data/documentation/mustache-spec { };
 
-  mustache-tcl = callPackage ../development/libraries/mustache-tcl { };
-
   mustache-go = callPackage ../development/tools/mustache-go { };
 
   mustache-hpp = callPackage ../development/libraries/mustache-hpp { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f1d40ccc835b..7e00010578e4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24089,9 +24089,9 @@ with self; {
       hash = "sha256-+DhYd6Sp7Z89OQPS0PfNcPrDzmgyxg9gCmghzuP7WHI=";
     };
     propagatedBuildInputs = [
-      pkgs.bwidget
+      pkgs.tclPackages.bwidget
       pkgs.tcl
-      pkgs.tix
+      pkgs.tclPackages.tix
       pkgs.tk
     ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.apple_sdk.frameworks.CoreServices ];
diff --git a/pkgs/top-level/tcl-packages.nix b/pkgs/top-level/tcl-packages.nix
index 2bb488b0710e..6be1844b4c36 100644
--- a/pkgs/top-level/tcl-packages.nix
+++ b/pkgs/top-level/tcl-packages.nix
@@ -14,5 +14,8 @@ lib.makeScope newScope (
     inherit tcl tk;
     inherit (tcl) mkTclDerivation tclPackageHook;
 
+    critcl = self.callPackage ../development/tcl-modules/critcl {
+      tcllib = self.tcllib.override { withCritcl = false; };
+    };
   })
 )
