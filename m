From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use stdenv's {configure,c?make}Flags instead of hooks
Date: Sun, 07 Apr 2024 11:03:59 +0000
Message-ID: <302314.patch.6fb870fced56@nixpkgs.nixlore.dev>
In-Reply-To: <302314@nixpkgs.nixlore.dev>
References: <302314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302314/commits/6fb870fced56f2df05871abebfe0ab4e2056cc71
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a large inconsistency on how configure, make and cmake flags
are set when they need to refer to placeholders like out, bin, lib.

We see variants like: ${placeholder "out"}, $$out or $(out) of which some are
all only valid in certain contexts.
The stdenv shorthands like configureFlags are not directly substituting
environment variables.

This commit replaces the usage of $$out and $(out) with ${placeholder "out"}
---
 .../applications/editors/emacs/make-emacs.nix |  2 +-
 pkgs/applications/editors/xedit/default.nix   |  8 ++++---
 .../file-managers/spacefm/default.nix         |  5 +---
 .../silc-client/default.nix                   |  8 +++----
 .../science/logic/stp/default.nix             | 13 +++++------
 .../science/misc/boinc/default.nix            |  6 +++--
 pkgs/by-name/ha/havoc/package.nix             |  2 +-
 pkgs/desktops/gnustep/make/default.nix        |  5 +---
 pkgs/desktops/mate/atril/default.nix          |  2 +-
 pkgs/desktops/mate/caja-dropbox/default.nix   |  2 +-
 .../desktops/mate/caja-extensions/default.nix |  2 +-
 pkgs/desktops/mate/engrampa/default.nix       |  2 +-
 pkgs/desktops/mate/python-caja/default.nix    |  2 +-
 .../development/compilers/mercury/default.nix | 15 +++++++-----
 .../interpreters/lfe/generic-builder.nix      |  2 +-
 pkgs/development/libraries/libofa/default.nix |  7 +++---
 pkgs/development/libraries/tsocks/default.nix |  3 ++-
 .../development/tools/misc/dbench/default.nix |  3 ++-
 .../tools/ocaml/opam/installer.nix            |  5 +++-
 pkgs/games/freesweep/default.nix              |  2 +-
 pkgs/misc/cups/drivers/cups-bjnp/default.nix  |  2 +-
 pkgs/misc/screensavers/xlockmore/default.nix  |  8 +++----
 pkgs/os-specific/linux/nfs-utils/default.nix  |  6 +++--
 pkgs/os-specific/linux/pam_u2f/default.nix    |  4 +---
 .../mod_auth_mellon/default.nix               |  5 +++-
 pkgs/servers/irker/default.nix                |  2 +-
 pkgs/servers/osmocom/libosmo-sccp/default.nix |  2 +-
 pkgs/servers/sip/sipwitch/default.nix         |  4 +---
 pkgs/servers/sql/postgresql/ext/postgis.nix   | 23 ++++++++++++++++---
 pkgs/tools/X11/xlogo/default.nix              |  2 +-
 pkgs/tools/backup/tarsnap/default.nix         |  4 +---
 pkgs/tools/cd-dvd/brasero/default.nix         |  8 ++++---
 pkgs/tools/graphics/scanbd/default.nix        |  2 +-
 .../misc/libbitcoin/libbitcoin-explorer.nix   |  2 +-
 pkgs/tools/misc/vorbisgain/default.nix        |  3 ++-
 .../networking/curl-impersonate/default.nix   |  7 +++---
 pkgs/tools/networking/zerotierone/default.nix |  2 +-
 pkgs/tools/security/softhsm/default.nix       |  8 ++++---
 pkgs/tools/text/highlight/default.nix         |  9 +++++---
 39 files changed, 114 insertions(+), 85 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index a52533564616..885ebed72542 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -326,7 +326,7 @@ mkDerivation (finalAttrs: {
     "--with-xpm=no"
   ])
   ++ lib.optionals (variant == "macport") [
-    "--enable-mac-app=$$out/Applications"
+    "--enable-mac-app=${placeholder "out"}/Applications"
     "--with-gnutls=yes"
     "--with-mac"
     "--with-xml2=yes"
diff --git a/pkgs/applications/editors/xedit/default.nix b/pkgs/applications/editors/xedit/default.nix
index 6fa4a67dfd6b..e82b366af4a2 100644
--- a/pkgs/applications/editors/xedit/default.nix
+++ b/pkgs/applications/editors/xedit/default.nix
@@ -37,9 +37,11 @@ stdenv.mkDerivation rec {
     libXt
   ];
 
-  configureFlags = [
-    "--with-lispdir=$out/share/X11/xedit/lisp"
-    "--with-appdefaultdir=$out/share/X11/app-defaults"
+  configureFlags = let
+    out = placeholder out;
+  in [
+    "--with-lispdir=${out}/share/X11/xedit/lisp"
+    "--with-appdefaultdir=${out}/share/X11/app-defaults"
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/file-managers/spacefm/default.nix b/pkgs/applications/file-managers/spacefm/default.nix
index 1cab33edb944..779c38343a2e 100644
--- a/pkgs/applications/file-managers/spacefm/default.nix
+++ b/pkgs/applications/file-managers/spacefm/default.nix
@@ -30,12 +30,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-bash-path=${pkgs.bash}/bin/bash"
+    "--sysconfdir=${placeholder "out"}/etc"
   ];
 
-  preConfigure = ''
-    configureFlags="$configureFlags --sysconfdir=$out/etc"
-  '';
-
   postInstall = ''
     rm -f $out/etc/spacefm/spacefm.conf
     ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf
diff --git a/pkgs/applications/networking/instant-messengers/silc-client/default.nix b/pkgs/applications/networking/instant-messengers/silc-client/default.nix
index 9dd94225acfe..37a3e5a814cf 100644
--- a/pkgs/applications/networking/instant-messengers/silc-client/default.nix
+++ b/pkgs/applications/networking/instant-messengers/silc-client/default.nix
@@ -19,11 +19,9 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  configureFlags = [ "--with-ncurses=${ncurses.dev}" ];
-
-  preConfigure = lib.optionalString enablePlugin ''
-    configureFlags="$configureFlags --with-silc-plugin=$out/lib/irssi"
-  '';
+  configureFlags = [
+    "--with-ncurses=${ncurses.dev}"
+  ] ++ lib.optionalString enablePlugin [ "--with-silc-plugin=${placeholder "out"}/lib/irssi" ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ perl glib ncurses ];
diff --git a/pkgs/applications/science/logic/stp/default.nix b/pkgs/applications/science/logic/stp/default.nix
index fb41ea07f5a1..ff09dd402184 100644
--- a/pkgs/applications/science/logic/stp/default.nix
+++ b/pkgs/applications/science/logic/stp/default.nix
@@ -29,15 +29,14 @@ stdenv.mkDerivation rec {
   buildInputs = [ boost zlib minisat cryptominisat python3 ];
   nativeBuildInputs = [ cmake bison flex perl ];
   preConfigure = ''
-    python_install_dir=$out/${python3Packages.python.sitePackages}
-    mkdir -p $python_install_dir
-    cmakeFlagsArray=(
-      $cmakeFlagsArray
-      "-DBUILD_SHARED_LIBS=ON"
-      "-DPYTHON_LIB_INSTALL_DIR=$python_install_dir"
-    )
+    mkdir -p $out/${python3Packages.python.sitePackages}
   '';
 
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DPYTHON_LIB_INSTALL_DIR=${placeholder "out"}/${python3Packages.python.sitePackages}"
+  ];
+
   meta = with lib; {
     description = "Simple Theorem Prover";
     maintainers = with maintainers; [ McSinyx ];
diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
index b2a76f5fb252..043d2825cdc4 100644
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ b/pkgs/applications/science/misc/boinc/default.nix
@@ -63,12 +63,14 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     ./_autosetup
-    configureFlags="$configureFlags --sysconfdir=$out/etc"
   '';
 
   enableParallelBuilding = true;
 
-  configureFlags = [ "--disable-server" ] ++ lib.optionals headless [ "--disable-manager" ];
+  configureFlags = [
+    "--disable-server"
+    "--sysconfdir=${placeholder "out"}/etc"
+  ] ++ lib.optionals headless [ "--disable-manager" ];
 
   postInstall = ''
     install --mode=444 -D 'client/scripts/boinc-client.service' "$out/etc/systemd/system/boinc.service"
diff --git a/pkgs/by-name/ha/havoc/package.nix b/pkgs/by-name/ha/havoc/package.nix
index ed9f77ec5656..ea35e5e8668c 100644
--- a/pkgs/by-name/ha/havoc/package.nix
+++ b/pkgs/by-name/ha/havoc/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
-  installFlags = [ "PREFIX=$$out" ];
+  installFlags = [ "PREFIX=$(out)" ];
 
   postInstall = ''
     install -Dm 644 havoc.cfg -t $out/etc/havoc/
diff --git a/pkgs/desktops/gnustep/make/default.nix b/pkgs/desktops/gnustep/make/default.nix
index 290e3004497f..a140332011dc 100644
--- a/pkgs/desktops/gnustep/make/default.nix
+++ b/pkgs/desktops/gnustep/make/default.nix
@@ -17,12 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-layout=fhs-system"
     "--disable-install-p"
+    "--with-config-file=${placeholder "out"}/etc/GNUstep/GNUstep.conf"
   ];
 
-  preConfigure = ''
-    configureFlags="$configureFlags --with-config-file=$out/etc/GNUstep/GNUstep.conf"
-  '';
-
   makeFlags = [
     "GNUSTEP_INSTALLATION_DOMAIN=SYSTEM"
   ];
diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index 611721da3642..71df13284d8b 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
   env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
-  makeFlags = [ "cajaextensiondir=$$out/lib/caja/extensions-2.0" ];
+  makeFlags = [ "cajaextensiondir=$(out)/lib/caja/extensions-2.0" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/desktops/mate/caja-dropbox/default.nix b/pkgs/desktops/mate/caja-dropbox/default.nix
index 7841d0769a36..db5e92e30c58 100644
--- a/pkgs/desktops/mate/caja-dropbox/default.nix
+++ b/pkgs/desktops/mate/caja-dropbox/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  configureFlags = [ "--with-caja-extension-dir=$$out/lib/caja/extensions-2.0" ];
+  configureFlags = [ "--with-caja-extension-dir=${placeholder "out"}/lib/caja/extensions-2.0" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/desktops/mate/caja-extensions/default.nix b/pkgs/desktops/mate/caja-extensions/default.nix
index d3bc563f0729..ffa6e63d744b 100644
--- a/pkgs/desktops/mate/caja-extensions/default.nix
+++ b/pkgs/desktops/mate/caja-extensions/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
+  configureFlags = [ "--with-cajadir=${placeholder "out"}/lib/caja/extensions-2.0" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/desktops/mate/engrampa/default.nix b/pkgs/desktops/mate/engrampa/default.nix
index d5fb1aea2bbe..074c0f6349a9 100644
--- a/pkgs/desktops/mate/engrampa/default.nix
+++ b/pkgs/desktops/mate/engrampa/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
-    "--with-cajadir=$$out/lib/caja/extensions-2.0"
+    "--with-cajadir=${placeholder "out"}/lib/caja/extensions-2.0"
   ] ++ lib.optionals withMagic [
     "--enable-magic"
   ];
diff --git a/pkgs/desktops/mate/python-caja/default.nix b/pkgs/desktops/mate/python-caja/default.nix
index 7f668cdde996..4e06ec08a696 100644
--- a/pkgs/desktops/mate/python-caja/default.nix
+++ b/pkgs/desktops/mate/python-caja/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     python3Packages.pygobject3
   ];
 
-  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
+  configureFlags = [ "--with-cajadir=${placeholder "out"}/lib/caja/extensions-2.0" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/compilers/mercury/default.nix b/pkgs/development/compilers/mercury/default.nix
index d2e15dc6fc23..a502692fb657 100644
--- a/pkgs/development/compilers/mercury/default.nix
+++ b/pkgs/development/compilers/mercury/default.nix
@@ -22,14 +22,17 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  preConfigure = ''
-    mkdir -p $out/lib/mercury/cgi-bin ;
-    configureFlags="--enable-deep-profiler=$out/lib/mercury/cgi-bin";
-  '';
+  configureFlags = [
+    "--enable-deep-profiler=${placeholder "out"}/lib/mercury/cgi-bin"
+  ]
 
-  preBuild = ''
+  makeFlags = [
     # Mercury buildsystem does not take -jN directly.
-    makeFlags="PARALLEL=-j$NIX_BUILD_CORES" ;
+    "PARALLEL=-j$NIX_BUILD_CORES"
+  ];
+
+  preConfigure = ''
+    mkdir -p $out/lib/mercury/cgi-bin
   '';
 
   postInstall = ''
diff --git a/pkgs/development/interpreters/lfe/generic-builder.nix b/pkgs/development/interpreters/lfe/generic-builder.nix
index 1589121d998d..6bddc8cb629f 100644
--- a/pkgs/development/interpreters/lfe/generic-builder.nix
+++ b/pkgs/development/interpreters/lfe/generic-builder.nix
@@ -40,7 +40,7 @@ buildRebar3 {
   doCheck     = true;
   checkTarget = "travis";
 
-  makeFlags = [ "-e" "MANDB=''" "PREFIX=$$out"];
+  makeFlags = [ "-e" "MANDB=''" "PREFIX=$(out)"];
 
   # These installPhase tricks are based on Elixir's Makefile.
   # TODO: Make, upload, and apply a patch.
diff --git a/pkgs/development/libraries/libofa/default.nix b/pkgs/development/libraries/libofa/default.nix
index a64afbb930ae..c1ae7ca9ee99 100644
--- a/pkgs/development/libraries/libofa/default.nix
+++ b/pkgs/development/libraries/libofa/default.nix
@@ -19,9 +19,10 @@ stdenv.mkDerivation rec {
 
   setOutputFlags = false;
 
-  preConfigure = ''
-    configureFlagsArray=(--includedir=$dev/include --libdir=$out/lib)
-  '';
+  configureFlags = [
+    "--includedir=${placeholder "dev"}/include"
+    "--libdir=${placeholder "out"}/lib"
+  ];
 
   propagatedBuildInputs = [ expat curl fftw ];
 
diff --git a/pkgs/development/libraries/tsocks/default.nix b/pkgs/development/libraries/tsocks/default.nix
index c12f9a44ac6d..a11399155728 100644
--- a/pkgs/development/libraries/tsocks/default.nix
+++ b/pkgs/development/libraries/tsocks/default.nix
@@ -14,9 +14,10 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     sed -i -e "s,\\\/usr,"$(echo $out|sed -e "s,\\/,\\\\\\\/,g")",g" tsocks
     substituteInPlace tsocks --replace /usr $out
-    export configureFlags="$configureFlags --libdir=$out/lib"
   '';
 
+  configureFlags = [ "--libdir=${placeholder "out"}/lib" ];
+
   preBuild = ''
     # We don't need the saveme binary, it is in fact never stored and we're
     # never injecting stuff into ld.so.preload anyway
diff --git a/pkgs/development/tools/misc/dbench/default.nix b/pkgs/development/tools/misc/dbench/default.nix
index 796536b9e2aa..1ef3243b9027 100644
--- a/pkgs/development/tools/misc/dbench/default.nix
+++ b/pkgs/development/tools/misc/dbench/default.nix
@@ -22,9 +22,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     ./autogen.sh
-    configureFlagsArray+=("--datadir=$out/share/dbench")
   '';
 
+  configureFlags = [ "--datadir=${placeholder "out"}/share/dbench" ];
+
   postInstall = ''
     cp -R loadfiles/* $out/share/dbench/doc/dbench/loadfiles
 
diff --git a/pkgs/development/tools/ocaml/opam/installer.nix b/pkgs/development/tools/ocaml/opam/installer.nix
index a56621267df3..2ed9aa9d05b3 100644
--- a/pkgs/development/tools/ocaml/opam/installer.nix
+++ b/pkgs/development/tools/ocaml/opam/installer.nix
@@ -8,7 +8,10 @@ ocamlPackages.buildDunePackage {
   inherit (opam) version src;
   nativeBuildInputs = [ unzip ];
 
-  configureFlags = [ "--disable-checks" "--prefix=$out" ];
+  configureFlags = [
+    "--disable-checks"
+    "--prefix=${placeholder "out"}"
+  ];
   buildInputs = with ocamlPackages; [ opam-format cmdliner ];
 
   meta = opam.meta // {
diff --git a/pkgs/games/freesweep/default.nix b/pkgs/games/freesweep/default.nix
index 8add760f930b..ef1a885760a4 100644
--- a/pkgs/games/freesweep/default.nix
+++ b/pkgs/games/freesweep/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook installShellFiles ];
   buildInputs = [ ncurses ];
 
-  configureFlags = [ "--with-prefsdir=$out/share" ];
+  configureFlags = [ "--with-prefsdir=${placeholder "out"}/share" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/misc/cups/drivers/cups-bjnp/default.nix b/pkgs/misc/cups/drivers/cups-bjnp/default.nix
index 6c8c8f21a3a2..32a8df277c6a 100644
--- a/pkgs/misc/cups/drivers/cups-bjnp/default.nix
+++ b/pkgs/misc/cups/drivers/cups-bjnp/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0sb0vm1sf8ismzd9ba33qswxmsirj2z1b7lnyrc9v5ixm7q0bnrm";
   };
 
-  preConfigure = ''configureFlags="--with-cupsbackenddir=$out/lib/cups/backend"'';
+  configureFlags = [ "--with-cupsbackenddir=${placeholder "out"}/lib/cups/backend" ];
 
   buildInputs = [cups];
   env.NIX_CFLAGS_COMPILE = toString [
diff --git a/pkgs/misc/screensavers/xlockmore/default.nix b/pkgs/misc/screensavers/xlockmore/default.nix
index 79b4adae6eb2..065cf32ee528 100644
--- a/pkgs/misc/screensavers/xlockmore/default.nix
+++ b/pkgs/misc/screensavers/xlockmore/default.nix
@@ -17,9 +17,10 @@ stdenv.mkDerivation rec {
 
   # Don't try to install `xlock' setuid. Password authentication works
   # fine via PAM without super user privileges.
-  configureFlags =
-    [ "--disable-setuid"
-    ] ++ (lib.optional (pam != null) "--enable-pam");
+  configureFlags = [
+    "--disable-setuid"
+    "--enable-appdefaultdir=${placeholder "out"}/share/X11/app-defaults"
+  ] ++ (lib.optional (pam != null) "--enable-pam");
 
   postPatch =
     let makePath = p: lib.concatMapStringsSep " " (x: x + "/" + p) buildInputs;
@@ -27,7 +28,6 @@ stdenv.mkDerivation rec {
     in ''
       sed -i 's,\(for ac_dir in\),\1 ${inputs},' configure.ac
       sed -i 's,/usr/,/no-such-dir/,g' configure.ac
-      configureFlags+=" --enable-appdefaultdir=$out/share/X11/app-defaults"
     '';
 
   hardeningDisable = [ "format" ]; # no build output otherwise
diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 4fde1dcf910d..525df6724cbc 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -63,8 +63,6 @@ stdenv.mkDerivation rec {
       sed -i "s,/usr/sbin,$out/bin,g" utils/statd/statd.c
       sed -i "s,^PATH=.*,PATH=$out/bin:${statdPath}," utils/statd/start-statd
 
-      configureFlags="--with-start-statd=$out/bin/start-statd $configureFlags"
-
       substituteInPlace systemd/nfs-utils.service \
         --replace "/bin/true" "${coreutils}/bin/true"
 
@@ -77,6 +75,10 @@ stdenv.mkDerivation rec {
       sed '1i#include <stdint.h>' -i support/nsm/rpc.c
     '';
 
+  configureFlags = [
+    "--with-start-statd=${placeholder "out"}/bin/start-statd"
+  ];
+
   makeFlags = [
     "sbindir=$(out)/bin"
     "generator_dir=$(out)/etc/systemd/system-generators"
diff --git a/pkgs/os-specific/linux/pam_u2f/default.nix b/pkgs/os-specific/linux/pam_u2f/default.nix
index 085ff43a7935..dd9d6b070cab 100644
--- a/pkgs/os-specific/linux/pam_u2f/default.nix
+++ b/pkgs/os-specific/linux/pam_u2f/default.nix
@@ -12,9 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libfido2 pam openssl ];
 
-  preConfigure = ''
-    configureFlagsArray+=("--with-pam-dir=$out/lib/security")
-  '';
+  configureFlags = [ "--with-pam-dir=${placeholder "out"}/lib/security" ];
 
   # a no-op makefile to prevent building the fuzz targets
   postConfigure = ''
diff --git a/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix b/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix
index 5dd2fee040e9..2054fb2de203 100644
--- a/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix
@@ -15,7 +15,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config autoconf automake ];
   buildInputs = [ apacheHttpd curl glib lasso libtool libxml2 libxslt openssl xmlsec ];
 
-  configureFlags = ["--with-apxs2=${apacheHttpd.dev}/bin/apxs" "--exec-prefix=$out"];
+  configureFlags = [
+    "--with-apxs2=${apacheHttpd.dev}/bin/apxs"
+    "--exec-prefix=${placeholder "out"}"
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/servers/irker/default.nix b/pkgs/servers/irker/default.nix
index 28f6b60cf76b..5dac11ad4000 100644
--- a/pkgs/servers/irker/default.nix
+++ b/pkgs/servers/irker/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
 
   installFlags = [
     "prefix=/"
-    "DESTDIR=$$out"
+    "DESTDIR=$(out)"
   ];
 
   meta = with lib; {
diff --git a/pkgs/servers/osmocom/libosmo-sccp/default.nix b/pkgs/servers/osmocom/libosmo-sccp/default.nix
index d8a27e2704fe..5958baa9f6f3 100644
--- a/pkgs/servers/osmocom/libosmo-sccp/default.nix
+++ b/pkgs/servers/osmocom/libosmo-sccp/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-GrC++v7PCAnaEtMFt+el/ct2g+/9Axev04g/jMIGyOQ=";
   };
 
-  configureFlags = [ "--with-systemdsystemunitdir=$out" ];
+  configureFlags = [ "--with-systemdsystemunitdir=${placeholder "out"}" ];
 
   postPatch = ''
     echo "${version}" > .tarball-version
diff --git a/pkgs/servers/sip/sipwitch/default.nix b/pkgs/servers/sip/sipwitch/default.nix
index 4f4f5e44ee60..02a6db22a190 100644
--- a/pkgs/servers/sip/sipwitch/default.nix
+++ b/pkgs/servers/sip/sipwitch/default.nix
@@ -12,9 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ ucommon libosip libexosip gnutls zlib ];
 
-  preConfigure = ''
-    export configureFlags="--sysconfdir=$out/etc"
-  '';
+  configureFlags = [ "--sysconfdir=${placeholder "out"}/etc" ];
 
   doCheck = true;
 
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 523bd154f6e5..64246393dac8 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -19,6 +19,9 @@
 
 let
   gdal = gdalMinimal;
+
+  out = placeholder "out";
+  doc = placeholder "doc";
 in
 stdenv.mkDerivation rec {
   pname = "postgis";
@@ -39,12 +42,26 @@ stdenv.mkDerivation rec {
   # postgis config directory assumes /include /lib from the same root for json-c library
   env.NIX_LDFLAGS = "-L${lib.getLib json_c}/lib";
 
+  configureFlags = [
+    "--datadir=${out}/share/postgresql"
+    "--datarootdir=${out}/share/postgresql"
+    "--bindir=${out}/bin"
+    "--docdir=${doc}/share/doc/${pname}"
+    "--with-gdalconfig=${gdal}/bin/gdal-config"
+    "--with-jsondir=${json_c.dev}"
+    "--disable-extension-upgrades-install"
+  ];
+
+  makeFlags = [
+    "PERL=${perl}/bin/perl"
+    "datadir=${out}/share/postgresql"
+    "pkglibdir=${out}/lib"
+    "bindir=${out}/bin"
+    "docdir=${doc}/share/doc/${pname}"
+  ]
 
   preConfigure = ''
     sed -i 's@/usr/bin/file@${file}/bin/file@' configure
-    configureFlags="--datadir=$out/share/postgresql --datarootdir=$out/share/postgresql --bindir=$out/bin --docdir=$doc/share/doc/${pname} --with-gdalconfig=${gdal}/bin/gdal-config --with-jsondir=${json_c.dev} --disable-extension-upgrades-install"
-
-    makeFlags="PERL=${perl}/bin/perl datadir=$out/share/postgresql pkglibdir=$out/lib bindir=$out/bin docdir=$doc/share/doc/${pname}"
   '';
   postConfigure = ''
     sed -i "s|@mkdir -p \$(DESTDIR)\$(PGSQL_BINDIR)||g ;
diff --git a/pkgs/tools/X11/xlogo/default.nix b/pkgs/tools/X11/xlogo/default.nix
index 7b8e9bf52212..e8faae88a88e 100644
--- a/pkgs/tools/X11/xlogo/default.nix
+++ b/pkgs/tools/X11/xlogo/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xorg-autoconf autoreconfHook pkg-config ];
 
-  configureFlags = [ "--with-appdefaultdir=$out/share/X11/app-defaults" ];
+  configureFlags = [ "--with-appdefaultdir=${placeholder "out"}/share/X11/app-defaults" ];
 
   buildInputs = [ xorg.libX11 xorg.libXext xorg.libSM xorg.libXmu xorg.libXaw xorg.libXt ];
 
diff --git a/pkgs/tools/backup/tarsnap/default.nix b/pkgs/tools/backup/tarsnap/default.nix
index ad7fc761d843..a47f51332d09 100644
--- a/pkgs/tools/backup/tarsnap/default.nix
+++ b/pkgs/tools/backup/tarsnap/default.nix
@@ -15,9 +15,7 @@ stdenv.mkDerivation rec {
     sha256 = "1mbzq81l4my5wdhyxyma04sblr43m8p7ryycbpi6n78w1hwfbjmw";
   };
 
-  preConfigure = ''
-    configureFlags="--with-bash-completion-dir=$out/share/bash-completion/completions"
-  '';
+  configureFlags = [ "--with-bash-completion-dir=${placeholder "out"}/share/bash-completion/completions" ];
 
   patchPhase = ''
     substituteInPlace Makefile.in \
diff --git a/pkgs/tools/cd-dvd/brasero/default.nix b/pkgs/tools/cd-dvd/brasero/default.nix
index fb57e2d7decb..e94801675f89 100644
--- a/pkgs/tools/cd-dvd/brasero/default.nix
+++ b/pkgs/tools/cd-dvd/brasero/default.nix
@@ -30,9 +30,11 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  configureFlags = [
-    "--with-girdir=$out/share/gir-1.0"
-    "--with-typelibdir=$out/lib/girepository-1.0"
+  configureFlags = let
+    out = placeholder "out";
+  in [
+    "--with-girdir=${out}/share/gir-1.0"
+    "--with-typelibdir=${out}/lib/girepository-1.0"
   ];
 
   preFixup = ''
diff --git a/pkgs/tools/graphics/scanbd/default.nix b/pkgs/tools/graphics/scanbd/default.nix
index 3f2331a0de04..f3d8211703da 100644
--- a/pkgs/tools/graphics/scanbd/default.nix
+++ b/pkgs/tools/graphics/scanbd/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     "--disable-Werror"
     "--enable-udev"
     "--with-scanbdconfdir=/etc/scanbd"
-    "--with-systemdsystemunitdir=$out/lib/systemd/system"
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # AC_FUNC_MALLOC is broken on cross builds.
     "ac_cv_func_malloc_0_nonnull=yes"
diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin-explorer.nix b/pkgs/tools/misc/libbitcoin/libbitcoin-explorer.nix
index f14c19e0e474..e41afd695f3e 100644
--- a/pkgs/tools/misc/libbitcoin/libbitcoin-explorer.nix
+++ b/pkgs/tools/misc/libbitcoin/libbitcoin-explorer.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     "--with-tests=no"
     "--with-boost=${boost.dev}"
     "--with-boost-libdir=${boost.out}/lib"
-    "--with-bash-completiondir=$out/share/bash-completion/completions"
+    "--with-bash-completiondir=${placeholder "out"}/share/bash-completion/completions"
   ];
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/vorbisgain/default.nix b/pkgs/tools/misc/vorbisgain/default.nix
index e5a85049df0a..7209e120ddd1 100644
--- a/pkgs/tools/misc/vorbisgain/default.nix
+++ b/pkgs/tools/misc/vorbisgain/default.nix
@@ -15,9 +15,10 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     chmod -v +x configure
-    configureFlags="--mandir=$out/share/man"
   '';
 
+  configureFlags = [ "--mandir=${placeholder "out"}/share/man" ];
+
   meta = with lib; {
     homepage = "https://sjeng.org/vorbisgain.html";
     description = "A utility that corrects the volume of an Ogg Vorbis file to a predefined standardized loudness";
diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
index f4373e09b052..fd1dda69e55c 100644
--- a/pkgs/tools/networking/curl-impersonate/default.nix
+++ b/pkgs/tools/networking/curl-impersonate/default.nix
@@ -94,11 +94,12 @@ let
       export GOPATH=$TMPDIR/go
       export GOPROXY=file://${passthru.boringssl-go-modules}
       export GOSUMDB=off
-
-      # Need to get value of $out for this flag
-      configureFlagsArray+=("--with-libnssckbi=$out/lib")
     '';
 
+    configureFlags = [
+      "with-libnssckbi=${placeholder "out"}/lib"
+    ];
+
     postInstall = ''
       # Remove vestigial *-config script
       rm $out/bin/curl-impersonate-${name}-config
diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index 1bf10ce2c408..5dc7a07aa32f 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -73,7 +73,7 @@ in stdenv.mkDerivation {
     runHook postCheck
   '';
 
-  installFlags = [ "DESTDIR=$$out/upstream" ];
+  installFlags = [ "DESTDIR=$(out)/upstream" ];
 
   postInstall = ''
     mv $out/upstream/usr/sbin $out/bin
diff --git a/pkgs/tools/security/softhsm/default.nix b/pkgs/tools/security/softhsm/default.nix
index 648a4bc6515b..01d2841a2cac 100644
--- a/pkgs/tools/security/softhsm/default.nix
+++ b/pkgs/tools/security/softhsm/default.nix
@@ -10,11 +10,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-YSSUcwVLzRgRUZ75qYmogKe9zDbTF8nCVFf8YU30dfI=";
   };
 
-  configureFlags = [
+  configureFlags = let
+    out = placeholder "out";
+  in [
     "--with-crypto-backend=botan"
     "--with-botan=${lib.getDev botan2}"
-    "--sysconfdir=$out/etc"
-    "--localstatedir=$out/var"
+    "--sysconfdir=${out}/etc"
+    "--localstatedir=${out}/var"
     ];
 
   propagatedBuildInputs =
diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index d26d4fcc8423..f159757563f2 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -29,9 +29,12 @@ let
           --replace 'CXX=g++' 'CXX=clang++'
     '';
 
-    preConfigure = ''
-      makeFlags="PREFIX=$out conf_dir=$out/etc/highlight/ CXX=$CXX AR=$AR"
-    '';
+    makeFlags = [
+      "PREFIX=$(out)"
+      "conf_dir=$(out)/etc/highlight/"
+      "CXX=$$CXX"
+      "AR=$$AR"
+    ];
 
     # This has to happen _before_ the main build because it does a
     # `make clean' for some reason.
