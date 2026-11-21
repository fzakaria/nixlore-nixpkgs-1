From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] squeak: migrate to by-name
Date: Sat, 21 Nov 2026 17:06:37 +0000
Message-ID: <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
In-Reply-To: <591381@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381/commits/e3f360c37e7088a14da34643188dc7dc47cd9bf0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sq/squeak/cc-no-export-dynamic.patch      |  20 ++
 pkgs/by-name/sq/squeak/package.nix            | 247 ++++++++++++++++++
 .../sq/squeak/squeak-configure-version.patch  |  94 +++++++
 .../sq/squeak/squeak-plugins-discovery.patch  |  34 +++
 .../sq/squeak/squeak-squeaksh-nixpkgs.patch   |  40 +++
 .../squeak/cc-no-export-dynamic.patch         |  20 --
 pkgs/development/compilers/squeak/default.nix | 247 ------------------
 .../squeak/squeak-configure-version.patch     |  94 -------
 .../squeak/squeak-plugins-discovery.patch     |  34 ---
 .../squeak/squeak-squeaksh-nixpkgs.patch      |  40 ---
 pkgs/top-level/all-packages.nix               |   2 -
 11 files changed, 435 insertions(+), 437 deletions(-)
 create mode 100644 pkgs/by-name/sq/squeak/cc-no-export-dynamic.patch
 create mode 100644 pkgs/by-name/sq/squeak/package.nix
 create mode 100644 pkgs/by-name/sq/squeak/squeak-configure-version.patch
 create mode 100644 pkgs/by-name/sq/squeak/squeak-plugins-discovery.patch
 create mode 100644 pkgs/by-name/sq/squeak/squeak-squeaksh-nixpkgs.patch
 delete mode 100644 pkgs/development/compilers/squeak/cc-no-export-dynamic.patch
 delete mode 100644 pkgs/development/compilers/squeak/default.nix
 delete mode 100644 pkgs/development/compilers/squeak/squeak-configure-version.patch
 delete mode 100644 pkgs/development/compilers/squeak/squeak-plugins-discovery.patch
 delete mode 100644 pkgs/development/compilers/squeak/squeak-squeaksh-nixpkgs.patch

diff --git a/pkgs/by-name/sq/squeak/cc-no-export-dynamic.patch b/pkgs/by-name/sq/squeak/cc-no-export-dynamic.patch
new file mode 100644
index 000000000000..d4a1047d80d5
--- /dev/null
+++ b/pkgs/by-name/sq/squeak/cc-no-export-dynamic.patch
@@ -0,0 +1,20 @@
+diff --git a/platforms/unix/config/make.prg.in b/platforms/unix/config/make.prg.in
+index 96a64a1..05f6114 100644
+--- a/platforms/unix/config/make.prg.in
++++ b/platforms/unix/config/make.prg.in
+@@ -8,13 +8,13 @@ o		= .o
+ a		= .a
+ x		=
+ COMPILE		= $(CC) $(CFLAGS) $(CPPFLAGS) $(XCFLAGS) \
+-		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -c -o
++		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -c -o
+ COMPILEIFP	= $(CC) $(CFLAGS) $(XCFLAGS) \
+ 		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -fno-omit-frame-pointer -c -o
+ CXXFLAGS	= $(CFLAGS) # Hack; can't be bothered to add CXXFLAGS to the configure mess
+ COMPILE.cpp = $(COMPILE.cc)
+ COMPILE.cc	= $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(XCFLAGS) \
+-		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -c -o
++		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -c -o
+ LINK		= $(LIBTOOL) --mode=link \
+ 		  $(CC) $(CFLAGS) $(XCFLAGS) \
+ 		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -o
diff --git a/pkgs/by-name/sq/squeak/package.nix b/pkgs/by-name/sq/squeak/package.nix
new file mode 100644
index 000000000000..7a1833d4e8bb
--- /dev/null
+++ b/pkgs/by-name/sq/squeak/package.nix
@@ -0,0 +1,247 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  fetchurl,
+  fetchzip,
+  autoconf,
+  automake,
+  autoreconfHook,
+  dos2unix,
+  file,
+  perl,
+  pkg-config,
+  alsa-lib,
+  coreutils,
+  freetype,
+  glib,
+  glibc,
+  gnugrep,
+  libGL,
+  libpulseaudio,
+  libtool,
+  libuuid,
+  openssl,
+  pango,
+  libx11,
+  squeakImageHash ? null,
+  squeakSourcesHash ? null,
+  squeakSourcesVersion ? null,
+  squeakVersion ? null,
+  squeakVmCommitHash ? null,
+  squeakVmCommitHashHash ? null,
+  squeakVmHash ? null,
+  squeakVmVersion ? null,
+}@args:
+let
+  nullableOr = o: default: if o == null then default else o;
+in
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "squeak";
+  version = finalAttrs.squeakVersion;
+
+  bits = clangStdenv.hostPlatform.parsed.cpu.bits;
+
+  squeakVersion = nullableOr (args.squeakVersion or null) "5.3-19459";
+  squeakVersionSplit = builtins.split "-" finalAttrs.squeakVersion;
+  squeakVersionBase = builtins.elemAt finalAttrs.squeakVersionSplit 0;
+  squeakVersionBaseSplit = lib.splitVersion finalAttrs.squeakVersionBase;
+  squeakVersionMajor = builtins.elemAt finalAttrs.squeakVersionBaseSplit 0;
+  squeakVersionMinor = builtins.elemAt finalAttrs.squeakVersionBaseSplit 1;
+
+  squeakImageVersion = builtins.elemAt finalAttrs.squeakVersionSplit 2;
+
+  squeakSourcesVersion = nullableOr (args.squeakSourcesVersion or null) "50";
+
+  squeakVmVersion = nullableOr (args.squeakVmVersion or null) "5.0-202003021730";
+  squeakVmVersionSplit = builtins.split "-" finalAttrs.squeakVmVersion;
+  squeakVmVersionBase = builtins.elemAt finalAttrs.squeakVmVersionSplit 0;
+  squeakVmVersionBaseSplit = lib.splitVersion finalAttrs.squeakVmVersionBase;
+  squeakVmVersionMajor = builtins.elemAt finalAttrs.squeakVmVersionBaseSplit 0;
+  squeakVmVersionMinor = builtins.elemAt finalAttrs.squeakVmVersionBaseSplit 1;
+  squeakVmVersionRelease = builtins.elemAt finalAttrs.squeakVmVersionSplit 2;
+
+  squeakVmCommitHash = nullableOr (args.squeakVmCommitHash or null) (fetchurl {
+    url = "https://api.github.com/repos/OpenSmalltalk/opensmalltalk-vm/commits/${finalAttrs.squeakVmVersionRelease}";
+    curlOpts = "--header Accept:application/vnd.github.v3.sha";
+    hash = nullableOr (args.squeakVmCommitHashHash or null
+    ) "sha256-quwmhpJlb2fp0fI9b03fBxSR44j1xmHPW20wkSqTOhQ=";
+  });
+
+  vmVersionRelease = finalAttrs.squeakVmVersionRelease; # "202003021730"
+  vmHash = finalAttrs.squeakVmCommitHash;
+
+  vmSrcUrl = "https://github.com/OpenSmalltalk/opensmalltalk-vm.git";
+  src = fetchFromGitHub {
+    owner = "OpenSmalltalk";
+    repo = "opensmalltalk-vm";
+    rev = finalAttrs.squeakVmVersionRelease;
+    hash = nullableOr (args.squeakVmHash or null) "sha256-rNJn5ya+7ggC21MpwSrl2ByJDjVycONKHADboH7dQLM=";
+  };
+  imageSrc =
+    let
+      squeakImageName = "Squeak${finalAttrs.squeakVersionBase}-${finalAttrs.squeakImageVersion}-${toString finalAttrs.bits}bit";
+    in
+    fetchzip {
+      url = "https://files.squeak.org/${finalAttrs.squeakVersionBase}/${squeakImageName}/${squeakImageName}.zip";
+      name = "source";
+      stripRoot = false;
+      hash = nullableOr (args.squeakImageHash or null
+      ) "sha256-wDuRyc/DNqG1D4DzyBkUvrzFkBlXBtbpnANZlRV/Fas=";
+    };
+  sourcesSrc = fetchurl {
+    url = "https://files.squeak.org/sources_files/SqueakV${finalAttrs.squeakSourcesVersion}.sources.gz";
+    hash = nullableOr (args.squeakSourcesHash or null
+    ) "sha256-ZViZ1VgI32LwLTEyw7utp8oaAK3UmCNJnHqsGm1IKYE=";
+  };
+
+  vmBuild = "linux64x64";
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    autoreconfHook
+    dos2unix
+    file
+    perl
+    pkg-config
+  ];
+  buildInputs = [
+    alsa-lib
+    coreutils
+    freetype
+    glib
+    glibc
+    gnugrep
+    libGL
+    libpulseaudio
+    libtool
+    libuuid
+    openssl
+    pango
+    libx11
+  ];
+
+  postUnpack = ''
+    for file in "${finalAttrs.imageSrc}"/*.{image,changes}; do
+      gzip -c "$file" > "$sourceRoot/''${file##"${finalAttrs.imageSrc}"/}.gz"
+    done
+  '';
+
+  prePatch = ''
+    dos2unix platforms/unix/plugins/*/{Makefile.inc,acinclude.m4}
+  '';
+
+  patches = [
+    ./squeak-configure-version.patch
+    ./squeak-plugins-discovery.patch
+    ./squeak-squeaksh-nixpkgs.patch
+    # it looks like -export-dynamic is being passed erroneously to the compiler,
+    # as it is a linker flag and at this step the build is just compiling notice the -c flag.
+    ./cc-no-export-dynamic.patch
+  ];
+
+  postPatch = ''
+    vmVersionDate=$(sed 's/\([0-9][0-9][0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)/\1-\2-\3T\4:\5+0000/' <<< "${finalAttrs.vmVersionRelease}")
+    vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "$vmVersionDate")
+    vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
+    vmHash=$(< "${finalAttrs.vmHash}")
+    vmAbbrevHash=''${vmHash:0:12}
+    printf '%s\n' "$vmAbbrevHash"
+    for vmVersionFile in $vmVersionFiles; do
+      substituteInPlace "$vmVersionFile" \
+        --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
+        --replace "\$URL\$" "\$URL: ${finalAttrs.vmSrcUrl} \$" \
+        --replace "\$Rev\$" "\$Rev: ${finalAttrs.vmVersionRelease} \$" \
+        --replace "\$CommitHash\$" "\$CommitHash: ''${vmAbbrevHash} \$"
+    done
+    patchShebangs --build ./"build.${finalAttrs.vmBuild}"/squeak.cog.spur ./scripts
+    for squeaksh in ./platforms/unix/config/{,bin.}squeak.sh.in; do
+      substituteInPlace "$squeaksh" \
+        --subst-var-by 'glibc' ${lib.escapeShellArg (lib.getBin glibc)} \
+        --subst-var-by 'gnugrep' ${lib.escapeShellArg (lib.getBin gnugrep)}
+    done
+    substituteInPlace ./platforms/unix/config/mkmf \
+      --replace '/bin/rm ' '${coreutils}/bin/rm '
+  '';
+
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: vm/vm.a(cogit.o):spur64src/vm/cogitX64SysV.c:2552: multiple definition of
+  #       `traceStores'; vm/vm.a(gcc3x-cointerp.o):spur64src/vm/cogit.h:140: first defined here
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-fcommon"
+      # C23 default rejects implicit declarations (e.g. close() without <unistd.h>).
+      "-std=gnu17"
+    ]
+    ++ (lib.optionals clangStdenv.cc.isClang [
+      # LLVM 16 turned these into errors (rightly, perhaps.)
+      # Allow this package to continue to build despite this change.
+      "-Wno-error=int-conversion"
+      "-Wno-error=implicit-function-declaration"
+      "-Wno-error=incompatible-function-pointer-types"
+    ])
+  );
+
+  preAutoreconf = ''
+    pushd ./platforms/unix/config > /dev/null
+    ./mkacinc > ./acplugins.m4
+  '';
+  postAutoreconf = ''
+    rm ./acplugins.m4
+    popd > /dev/null
+  '';
+
+  preConfigure = ''
+    if [ -z "''${dontFixLibtool:-}" ]; then
+        local i
+        find ./platforms/unix/config -iname "ltmain.sh" -print0 | while IFS=''' read -r -d ''' i; do
+            echo "fixing libtool script $i"
+            fixLibtool "$i"
+        done
+    fi
+
+    substituteInPlace ./platforms/unix/config/configure \
+      --replace "/usr/bin/file" "${file}/bin/file"
+    cd ./"build.${finalAttrs.vmBuild}"/squeak.cog.spur/build
+    substituteInPlace ./mvm \
+      --replace 'read a' 'a=y' \
+      --replace $'if [ $# -ge 1 ]; then\n\tINSTALLDIR="$1"; shift\nfi\n' "" \
+      --replace 'config/configure' 'config/configure "$@"' \
+      --replace 'make install' '# make install'
+  '';
+
+  configureFlags = [
+    "--disable-dynamicopenssl"
+    "SQ_MAJOR=${finalAttrs.squeakVersionMajor}"
+    "SQ_MINOR=${finalAttrs.squeakVersionMinor}"
+    "SQ_UPDATE=${finalAttrs.squeakImageVersion}"
+    "SQ_VERSION=${finalAttrs.squeakVersion}-${toString finalAttrs.bits}bit"
+    "SQ_SRC_VERSION=${finalAttrs.squeakSourcesVersion}"
+    "VM_MAJOR=${finalAttrs.squeakVmVersionMajor}"
+    "VM_MINOR=${finalAttrs.squeakVmVersionMinor}"
+    "VM_RELEASE=${finalAttrs.squeakVmVersionRelease}"
+    "VM_VERSION=${finalAttrs.squeakVmVersion}"
+  ];
+  configureScript = "./mvm";
+
+  installTargets = [
+    "install"
+    "install-image"
+  ];
+
+  postInstall = ''
+    rm "$out/squeak"
+    cp --no-preserve mode "${finalAttrs.sourcesSrc}" "$out"/lib/squeak/SqueakV${lib.escapeShellArg finalAttrs.squeakSourcesVersion}.sources
+  '';
+
+  meta = {
+    description = "Squeak virtual machine";
+    homepage = "https://opensmalltalk.org/";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/sq/squeak/squeak-configure-version.patch b/pkgs/by-name/sq/squeak/squeak-configure-version.patch
new file mode 100644
index 000000000000..46ba8e0448cb
--- /dev/null
+++ b/pkgs/by-name/sq/squeak/squeak-configure-version.patch
@@ -0,0 +1,94 @@
+--- a/platforms/unix/config/Makefile.install
++++ b/platforms/unix/config/Makefile.install
+@@ -101,10 +101,10 @@ uninstall-image : getversion
+ 
+ install-sources :
+ 	$(MKINSTALLDIRS) $(ROOT)$(imgdir)
+-	$(INSTALL_DATA) $(topdir)/SqueakV$(SQ_MAJOR).sources $(ROOT)$(imgdir)
++	$(INSTALL_DATA) $(topdir)/SqueakV$(SQ_SRC_VERSION).sources $(ROOT)$(imgdir)
+ 
+ uninstall-sources :
+-	@$(UNINSTALL) $(ROOT)$(imgdir) SqueakV$(SQ_MAJOR).sources
++	@$(UNINSTALL) $(ROOT)$(imgdir) SqueakV$(SQ_SRC_VERSION).sources
+ 
+ # npsqueak
+ 
+--- a/platforms/unix/config/configure.ac
++++ b/platforms/unix/config/configure.ac
+@@ -122,7 +122,7 @@ AC_SUBST(vmpdir)
+ AC_SUBST(vmmcfg)
+ AC_SUBST(blddir)
+ 
+-SQ_VERSION=${SQ_MAJOR}.${SQ_MINOR}-${SQ_UPDATE}
++AS_VAR_SET_IF([SQ_VERSION], [], [SQ_VERSION=${SQ_MAJOR}.${SQ_MINOR}-${SQ_UPDATE}])
+ 
+ AC_DEFINE_UNQUOTED(SQ_VERSION, "${SQ_VERSION}", [Squeak version])
+ 
+@@ -131,21 +131,24 @@ AC_SUBST(SQ_MINOR)
+ AC_SUBST(SQ_UPDATE)
+ AC_SUBST(SQ_VERSION)
+ 
++AS_VAR_SET_IF([SQ_SRC_VERSION], [], [SQ_SRC_VERSION=${SQ_MAJOR}])
++AC_SUBST(SQ_SRC_VERSION)
++
+ #VM_VERSION=${VM_MAJOR}.${VM_MINOR}-${VM_RELEASE}
+ 
+ #AC_DEFINE_UNQUOTED(VM_VERSION, "${VM_VERSION}", [VM version])
+ 
+-#AC_SUBST(VM_MAJOR)
+-#AC_SUBST(VM_MINOR)
+-#AC_SUBST(VM_RELEASE)
+-#AC_SUBST(VM_VERSION)
++AC_SUBST(VM_MAJOR)
++AC_SUBST(VM_MINOR)
++AC_SUBST(VM_RELEASE)
++AC_SUBST(VM_VERSION)
+ 
+ # libdir contains ${exec_prefix}, so we have to default and expand early
+ test "x$prefix" = xNONE && prefix=$ac_default_prefix
+ test "x$exec_prefix" = xNONE && exec_prefix='${prefix}'
+ imgdir=`eval echo ${libdir}/squeak`
+ expanded_relative_imgdir=`eval echo lib/squeak/${VM_VERSION}`
+-plgdir='${imgdir}/`${blddir}/getversion VERSION_TAG`'
++plgdir=`eval echo '${imgdir}'/${VM_VERSION}`
+ 
+ AC_SUBST(imgdir)
+ AC_SUBST(expanded_relative_imgdir)
+--- a/platforms/unix/config/inisqueak.in
++++ b/platforms/unix/config/inisqueak.in
+@@ -32,6 +32,7 @@
+ 
+ MAJOR=@SQ_MAJOR@
+ VERSION=@SQ_VERSION@
++SRC_VERSION=@SQ_SRC_VERSION@
+ 
+ prefix=@prefix@
+ exec_prefix=@exec_prefix@
+@@ -77,7 +78,7 @@ if test "$1" != ""; then
+ fi
+ 
+ SQUEAK=${bindir}/squeak
+-SOURCES=SqueakV${MAJOR}.sources
++SOURCES=SqueakV${SRC_VERSION}.sources
+ IMAGE=squeak.image.gz
+ CHANGES=squeak.changes.gz
+ 
+--- a/platforms/unix/config/make.cfg.in
++++ b/platforms/unix/config/make.cfg.in
+@@ -96,6 +96,16 @@ X_INCLUDES=	@X_INCLUDES@
+ X_LIBS=		@X_LIBS@
+ 
+ 
++SQ_MAJOR=	@SQ_MAJOR@
++SQ_MINOR=	@SQ_MINOR@
++SQ_UPDATE=	@SQ_UPDATE@
++SQ_VERSION=	@SQ_VERSION@
++SQ_SRC_VERSION=	@SQ_SRC_VERSION@
++VM_MAJOR=	@VM_MAJOR@
++VM_MINOR=	@VM_MINOR@
++VM_RELEASE=	@VM_RELEASE@
++VM_VERSION=	@VM_VERSION@
++
+ INTERP=		@INTERP@
+ 
+ VM_APP_ICONS=	@VM_APP_ICONS@
diff --git a/pkgs/by-name/sq/squeak/squeak-plugins-discovery.patch b/pkgs/by-name/sq/squeak/squeak-plugins-discovery.patch
new file mode 100644
index 000000000000..8d1aa20a6f35
--- /dev/null
+++ b/pkgs/by-name/sq/squeak/squeak-plugins-discovery.patch
@@ -0,0 +1,34 @@
+--- a/platforms/unix/plugins/UnicodePlugin/Makefile.inc
++++ b/platforms/unix/plugins/UnicodePlugin/Makefile.inc
+@@ -1,2 +1,2 @@
+-XCPPFLAGS=	-I/usr/include/cairo -I/usr/include/pango-1.0 -I/usr/include/glib-2.0  -I/usr/lib/glib-2.0/include -I/usr/lib/arm-linux-gnueabihf/glib-2.0/include -I/usr/lib/i386-linux-gnu/glib-2.0/include
++XCPPFLAGS=	[unicode_plugin_cflags]
+-XLDFLAGS= -lpangocairo-1.0 -lcairo -lpango-1.0 -lgobject-2.0 -lglib-2.0
++XLDFLAGS=	[unicode_plugin_libs]
+--- a/platforms/unix/plugins/UnicodePlugin/acinclude.m4
++++ b/platforms/unix/plugins/UnicodePlugin/acinclude.m4
+@@ -2,9 +2,14 @@
+ 
+ AC_MSG_CHECKING([for PangoCairo libraries])
+ save_CPPFLAGS="$CPPFLAGS"
+-CPPFLAGS="-I/usr/include/cairo -I/usr/include/pango-1.0 -I/usr/include/glib-2.0 -I/usr/lib/glib-2.0/include -I/usr/lib/arm-linux-gnueabihf/glib-2.0/include -I/usr/lib/i386-linux-gnu/glib-2.0/include"
++CPPFLAGS=`pkg-config --cflags glib-2.0 pangocairo`
+ AC_TRY_COMPILE([#include <pango/pangocairo.h>],[{}],[
+   AC_MSG_RESULT(yes)
++  PKG_CHECK_MODULES([UNICODE_PLUGIN],[glib-2.0 pangocairo])
++  AC_SUBST([UNICODE_PLUGIN_CFLAGS])
++  AC_SUBST([UNICODE_PLUGIN_LIBS])
++  AC_PLUGIN_DEFINE_UNQUOTED([unicode_plugin_cflags],[$UNICODE_PLUGIN_CFLAGS])
++  AC_PLUGIN_DEFINE_UNQUOTED([unicode_plugin_libs],[$UNICODE_PLUGIN_LIBS])
+ ],[
+   AC_MSG_RESULT(no)
+   AC_PLUGIN_DISABLE
+--- a/platforms/unix/plugins/XDisplayControlPlugin/acinclude.m4
++++ b/platforms/unix/plugins/XDisplayControlPlugin/acinclude.m4
+@@ -1,5 +1,3 @@
+ # Require X11
+ 
+-AC_CHECK_LIB(X11,XOpenDisplay,
+-  [AC_PLUGIN_USE_LIB(X11)],
+-  [AC_PLUGIN_DISABLE])
++AC_PLUGIN_CHECK_LIB(X11,XOpenDisplay)
diff --git a/pkgs/by-name/sq/squeak/squeak-squeaksh-nixpkgs.patch b/pkgs/by-name/sq/squeak/squeak-squeaksh-nixpkgs.patch
new file mode 100644
index 000000000000..e5fa380676f2
--- /dev/null
+++ b/pkgs/by-name/sq/squeak/squeak-squeaksh-nixpkgs.patch
@@ -0,0 +1,40 @@
+--- a/platforms/unix/config/bin.squeak.sh.in
++++ b/platforms/unix/config/bin.squeak.sh.in
+@@ -1,7 +1,7 @@
+ #!/bin/sh
+ # Run the VM, setting SQUEAK_PLUGINS if unset to the VM's containing directory
+ # if unset, and ensuring LD_LIBRARY_PATH includes the VM's containing directory.
+-BIN=`/usr/bin/dirname "$0"`/../@expanded_relative_imgdir@
++BIN=`dirname "$0"`/../@expanded_relative_imgdir@
+ GDB=
+ if [ "${SQUEAK_PLUGINS-unset}" = unset ]; then
+        export SQUEAK_PLUGINS="$BIN"
+@@ -26,7 +26,7 @@ fi
+ # libc (e.g. through the FFI) then it must use the same version that the VM uses
+ # and so it should take precedence over /lib libc.  This is done by setting
+ # LD_LIBRARY_PATH appropriately, based on ldd's idea of the libc use by the VM.
+-LIBC_SO="`/usr/bin/ldd "$BIN/squeak" | /bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
++LIBC_SO="`@glibc@/bin/ldd "$BIN/squeak" | @gnugrep@/bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
+ PLATFORMLIBDIR=`expr "$LIBC_SO" : '\(.*\)/libc.*'`
+ 
+ if [ "$PLATFORMLIBDIR" = "" ]; then
+--- a/platforms/unix/config/squeak.sh.in
++++ b/platforms/unix/config/squeak.sh.in
+@@ -1,7 +1,7 @@
+ #!/bin/sh
+ # Run the VM, setting SQUEAK_PLUGINS if unset to the VM's containing directory
+ # if unset, and ensuring LD_LIBRARY_PATH includes the VM's containing directory.
+-BIN=`/usr/bin/dirname "$0"`/@expanded_relative_imgdir@
++BIN=`dirname "$0"`/@expanded_relative_imgdir@
+ GDB=
+ if [ "${SQUEAK_PLUGINS-unset}" = unset ]; then
+        export SQUEAK_PLUGINS="$BIN"
+@@ -26,7 +26,7 @@ fi
+ # libc (e.g. through the FFI) then it must use the same version that the VM uses
+ # and so it should take precedence over /lib libc.  This is done by setting
+ # LD_LIBRARY_PATH appropriately, based on ldd's idea of the libc use by the VM.
+-LIBC_SO="`/usr/bin/ldd "$BIN/squeak" | /bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
++LIBC_SO="`@glibc@/bin/ldd "$BIN/squeak" | @gnugrep@/bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
+ PLATFORMLIBDIR=`expr "$LIBC_SO" : '\(.*\)/libc.*'`
+ 
+ if [ "$PLATFORMLIBDIR" = "" ]; then
diff --git a/pkgs/development/compilers/squeak/cc-no-export-dynamic.patch b/pkgs/development/compilers/squeak/cc-no-export-dynamic.patch
deleted file mode 100644
index d4a1047d80d5..000000000000
--- a/pkgs/development/compilers/squeak/cc-no-export-dynamic.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/platforms/unix/config/make.prg.in b/platforms/unix/config/make.prg.in
-index 96a64a1..05f6114 100644
---- a/platforms/unix/config/make.prg.in
-+++ b/platforms/unix/config/make.prg.in
-@@ -8,13 +8,13 @@ o		= .o
- a		= .a
- x		=
- COMPILE		= $(CC) $(CFLAGS) $(CPPFLAGS) $(XCFLAGS) \
--		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -c -o
-+		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -c -o
- COMPILEIFP	= $(CC) $(CFLAGS) $(XCFLAGS) \
- 		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -fno-omit-frame-pointer -c -o
- CXXFLAGS	= $(CFLAGS) # Hack; can't be bothered to add CXXFLAGS to the configure mess
- COMPILE.cpp = $(COMPILE.cc)
- COMPILE.cc	= $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(XCFLAGS) \
--		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -c -o
-+		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -c -o
- LINK		= $(LIBTOOL) --mode=link \
- 		  $(CC) $(CFLAGS) $(XCFLAGS) \
- 		  $(LDFLAGS) $(XLDFLAGS) $(TARGET_ARCH) -export-dynamic -o
diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
deleted file mode 100644
index 7a1833d4e8bb..000000000000
--- a/pkgs/development/compilers/squeak/default.nix
+++ /dev/null
@@ -1,247 +0,0 @@
-{
-  lib,
-  clangStdenv,
-  fetchFromGitHub,
-  fetchurl,
-  fetchzip,
-  autoconf,
-  automake,
-  autoreconfHook,
-  dos2unix,
-  file,
-  perl,
-  pkg-config,
-  alsa-lib,
-  coreutils,
-  freetype,
-  glib,
-  glibc,
-  gnugrep,
-  libGL,
-  libpulseaudio,
-  libtool,
-  libuuid,
-  openssl,
-  pango,
-  libx11,
-  squeakImageHash ? null,
-  squeakSourcesHash ? null,
-  squeakSourcesVersion ? null,
-  squeakVersion ? null,
-  squeakVmCommitHash ? null,
-  squeakVmCommitHashHash ? null,
-  squeakVmHash ? null,
-  squeakVmVersion ? null,
-}@args:
-let
-  nullableOr = o: default: if o == null then default else o;
-in
-clangStdenv.mkDerivation (finalAttrs: {
-  pname = "squeak";
-  version = finalAttrs.squeakVersion;
-
-  bits = clangStdenv.hostPlatform.parsed.cpu.bits;
-
-  squeakVersion = nullableOr (args.squeakVersion or null) "5.3-19459";
-  squeakVersionSplit = builtins.split "-" finalAttrs.squeakVersion;
-  squeakVersionBase = builtins.elemAt finalAttrs.squeakVersionSplit 0;
-  squeakVersionBaseSplit = lib.splitVersion finalAttrs.squeakVersionBase;
-  squeakVersionMajor = builtins.elemAt finalAttrs.squeakVersionBaseSplit 0;
-  squeakVersionMinor = builtins.elemAt finalAttrs.squeakVersionBaseSplit 1;
-
-  squeakImageVersion = builtins.elemAt finalAttrs.squeakVersionSplit 2;
-
-  squeakSourcesVersion = nullableOr (args.squeakSourcesVersion or null) "50";
-
-  squeakVmVersion = nullableOr (args.squeakVmVersion or null) "5.0-202003021730";
-  squeakVmVersionSplit = builtins.split "-" finalAttrs.squeakVmVersion;
-  squeakVmVersionBase = builtins.elemAt finalAttrs.squeakVmVersionSplit 0;
-  squeakVmVersionBaseSplit = lib.splitVersion finalAttrs.squeakVmVersionBase;
-  squeakVmVersionMajor = builtins.elemAt finalAttrs.squeakVmVersionBaseSplit 0;
-  squeakVmVersionMinor = builtins.elemAt finalAttrs.squeakVmVersionBaseSplit 1;
-  squeakVmVersionRelease = builtins.elemAt finalAttrs.squeakVmVersionSplit 2;
-
-  squeakVmCommitHash = nullableOr (args.squeakVmCommitHash or null) (fetchurl {
-    url = "https://api.github.com/repos/OpenSmalltalk/opensmalltalk-vm/commits/${finalAttrs.squeakVmVersionRelease}";
-    curlOpts = "--header Accept:application/vnd.github.v3.sha";
-    hash = nullableOr (args.squeakVmCommitHashHash or null
-    ) "sha256-quwmhpJlb2fp0fI9b03fBxSR44j1xmHPW20wkSqTOhQ=";
-  });
-
-  vmVersionRelease = finalAttrs.squeakVmVersionRelease; # "202003021730"
-  vmHash = finalAttrs.squeakVmCommitHash;
-
-  vmSrcUrl = "https://github.com/OpenSmalltalk/opensmalltalk-vm.git";
-  src = fetchFromGitHub {
-    owner = "OpenSmalltalk";
-    repo = "opensmalltalk-vm";
-    rev = finalAttrs.squeakVmVersionRelease;
-    hash = nullableOr (args.squeakVmHash or null) "sha256-rNJn5ya+7ggC21MpwSrl2ByJDjVycONKHADboH7dQLM=";
-  };
-  imageSrc =
-    let
-      squeakImageName = "Squeak${finalAttrs.squeakVersionBase}-${finalAttrs.squeakImageVersion}-${toString finalAttrs.bits}bit";
-    in
-    fetchzip {
-      url = "https://files.squeak.org/${finalAttrs.squeakVersionBase}/${squeakImageName}/${squeakImageName}.zip";
-      name = "source";
-      stripRoot = false;
-      hash = nullableOr (args.squeakImageHash or null
-      ) "sha256-wDuRyc/DNqG1D4DzyBkUvrzFkBlXBtbpnANZlRV/Fas=";
-    };
-  sourcesSrc = fetchurl {
-    url = "https://files.squeak.org/sources_files/SqueakV${finalAttrs.squeakSourcesVersion}.sources.gz";
-    hash = nullableOr (args.squeakSourcesHash or null
-    ) "sha256-ZViZ1VgI32LwLTEyw7utp8oaAK3UmCNJnHqsGm1IKYE=";
-  };
-
-  vmBuild = "linux64x64";
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    autoreconfHook
-    dos2unix
-    file
-    perl
-    pkg-config
-  ];
-  buildInputs = [
-    alsa-lib
-    coreutils
-    freetype
-    glib
-    glibc
-    gnugrep
-    libGL
-    libpulseaudio
-    libtool
-    libuuid
-    openssl
-    pango
-    libx11
-  ];
-
-  postUnpack = ''
-    for file in "${finalAttrs.imageSrc}"/*.{image,changes}; do
-      gzip -c "$file" > "$sourceRoot/''${file##"${finalAttrs.imageSrc}"/}.gz"
-    done
-  '';
-
-  prePatch = ''
-    dos2unix platforms/unix/plugins/*/{Makefile.inc,acinclude.m4}
-  '';
-
-  patches = [
-    ./squeak-configure-version.patch
-    ./squeak-plugins-discovery.patch
-    ./squeak-squeaksh-nixpkgs.patch
-    # it looks like -export-dynamic is being passed erroneously to the compiler,
-    # as it is a linker flag and at this step the build is just compiling notice the -c flag.
-    ./cc-no-export-dynamic.patch
-  ];
-
-  postPatch = ''
-    vmVersionDate=$(sed 's/\([0-9][0-9][0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)/\1-\2-\3T\4:\5+0000/' <<< "${finalAttrs.vmVersionRelease}")
-    vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "$vmVersionDate")
-    vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
-    vmHash=$(< "${finalAttrs.vmHash}")
-    vmAbbrevHash=''${vmHash:0:12}
-    printf '%s\n' "$vmAbbrevHash"
-    for vmVersionFile in $vmVersionFiles; do
-      substituteInPlace "$vmVersionFile" \
-        --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
-        --replace "\$URL\$" "\$URL: ${finalAttrs.vmSrcUrl} \$" \
-        --replace "\$Rev\$" "\$Rev: ${finalAttrs.vmVersionRelease} \$" \
-        --replace "\$CommitHash\$" "\$CommitHash: ''${vmAbbrevHash} \$"
-    done
-    patchShebangs --build ./"build.${finalAttrs.vmBuild}"/squeak.cog.spur ./scripts
-    for squeaksh in ./platforms/unix/config/{,bin.}squeak.sh.in; do
-      substituteInPlace "$squeaksh" \
-        --subst-var-by 'glibc' ${lib.escapeShellArg (lib.getBin glibc)} \
-        --subst-var-by 'gnugrep' ${lib.escapeShellArg (lib.getBin gnugrep)}
-    done
-    substituteInPlace ./platforms/unix/config/mkmf \
-      --replace '/bin/rm ' '${coreutils}/bin/rm '
-  '';
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: vm/vm.a(cogit.o):spur64src/vm/cogitX64SysV.c:2552: multiple definition of
-  #       `traceStores'; vm/vm.a(gcc3x-cointerp.o):spur64src/vm/cogit.h:140: first defined here
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      "-fcommon"
-      # C23 default rejects implicit declarations (e.g. close() without <unistd.h>).
-      "-std=gnu17"
-    ]
-    ++ (lib.optionals clangStdenv.cc.isClang [
-      # LLVM 16 turned these into errors (rightly, perhaps.)
-      # Allow this package to continue to build despite this change.
-      "-Wno-error=int-conversion"
-      "-Wno-error=implicit-function-declaration"
-      "-Wno-error=incompatible-function-pointer-types"
-    ])
-  );
-
-  preAutoreconf = ''
-    pushd ./platforms/unix/config > /dev/null
-    ./mkacinc > ./acplugins.m4
-  '';
-  postAutoreconf = ''
-    rm ./acplugins.m4
-    popd > /dev/null
-  '';
-
-  preConfigure = ''
-    if [ -z "''${dontFixLibtool:-}" ]; then
-        local i
-        find ./platforms/unix/config -iname "ltmain.sh" -print0 | while IFS=''' read -r -d ''' i; do
-            echo "fixing libtool script $i"
-            fixLibtool "$i"
-        done
-    fi
-
-    substituteInPlace ./platforms/unix/config/configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
-    cd ./"build.${finalAttrs.vmBuild}"/squeak.cog.spur/build
-    substituteInPlace ./mvm \
-      --replace 'read a' 'a=y' \
-      --replace $'if [ $# -ge 1 ]; then\n\tINSTALLDIR="$1"; shift\nfi\n' "" \
-      --replace 'config/configure' 'config/configure "$@"' \
-      --replace 'make install' '# make install'
-  '';
-
-  configureFlags = [
-    "--disable-dynamicopenssl"
-    "SQ_MAJOR=${finalAttrs.squeakVersionMajor}"
-    "SQ_MINOR=${finalAttrs.squeakVersionMinor}"
-    "SQ_UPDATE=${finalAttrs.squeakImageVersion}"
-    "SQ_VERSION=${finalAttrs.squeakVersion}-${toString finalAttrs.bits}bit"
-    "SQ_SRC_VERSION=${finalAttrs.squeakSourcesVersion}"
-    "VM_MAJOR=${finalAttrs.squeakVmVersionMajor}"
-    "VM_MINOR=${finalAttrs.squeakVmVersionMinor}"
-    "VM_RELEASE=${finalAttrs.squeakVmVersionRelease}"
-    "VM_VERSION=${finalAttrs.squeakVmVersion}"
-  ];
-  configureScript = "./mvm";
-
-  installTargets = [
-    "install"
-    "install-image"
-  ];
-
-  postInstall = ''
-    rm "$out/squeak"
-    cp --no-preserve mode "${finalAttrs.sourcesSrc}" "$out"/lib/squeak/SqueakV${lib.escapeShellArg finalAttrs.squeakSourcesVersion}.sources
-  '';
-
-  meta = {
-    description = "Squeak virtual machine";
-    homepage = "https://opensmalltalk.org/";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/development/compilers/squeak/squeak-configure-version.patch b/pkgs/development/compilers/squeak/squeak-configure-version.patch
deleted file mode 100644
index 46ba8e0448cb..000000000000
--- a/pkgs/development/compilers/squeak/squeak-configure-version.patch
+++ /dev/null
@@ -1,94 +0,0 @@
---- a/platforms/unix/config/Makefile.install
-+++ b/platforms/unix/config/Makefile.install
-@@ -101,10 +101,10 @@ uninstall-image : getversion
- 
- install-sources :
- 	$(MKINSTALLDIRS) $(ROOT)$(imgdir)
--	$(INSTALL_DATA) $(topdir)/SqueakV$(SQ_MAJOR).sources $(ROOT)$(imgdir)
-+	$(INSTALL_DATA) $(topdir)/SqueakV$(SQ_SRC_VERSION).sources $(ROOT)$(imgdir)
- 
- uninstall-sources :
--	@$(UNINSTALL) $(ROOT)$(imgdir) SqueakV$(SQ_MAJOR).sources
-+	@$(UNINSTALL) $(ROOT)$(imgdir) SqueakV$(SQ_SRC_VERSION).sources
- 
- # npsqueak
- 
---- a/platforms/unix/config/configure.ac
-+++ b/platforms/unix/config/configure.ac
-@@ -122,7 +122,7 @@ AC_SUBST(vmpdir)
- AC_SUBST(vmmcfg)
- AC_SUBST(blddir)
- 
--SQ_VERSION=${SQ_MAJOR}.${SQ_MINOR}-${SQ_UPDATE}
-+AS_VAR_SET_IF([SQ_VERSION], [], [SQ_VERSION=${SQ_MAJOR}.${SQ_MINOR}-${SQ_UPDATE}])
- 
- AC_DEFINE_UNQUOTED(SQ_VERSION, "${SQ_VERSION}", [Squeak version])
- 
-@@ -131,21 +131,24 @@ AC_SUBST(SQ_MINOR)
- AC_SUBST(SQ_UPDATE)
- AC_SUBST(SQ_VERSION)
- 
-+AS_VAR_SET_IF([SQ_SRC_VERSION], [], [SQ_SRC_VERSION=${SQ_MAJOR}])
-+AC_SUBST(SQ_SRC_VERSION)
-+
- #VM_VERSION=${VM_MAJOR}.${VM_MINOR}-${VM_RELEASE}
- 
- #AC_DEFINE_UNQUOTED(VM_VERSION, "${VM_VERSION}", [VM version])
- 
--#AC_SUBST(VM_MAJOR)
--#AC_SUBST(VM_MINOR)
--#AC_SUBST(VM_RELEASE)
--#AC_SUBST(VM_VERSION)
-+AC_SUBST(VM_MAJOR)
-+AC_SUBST(VM_MINOR)
-+AC_SUBST(VM_RELEASE)
-+AC_SUBST(VM_VERSION)
- 
- # libdir contains ${exec_prefix}, so we have to default and expand early
- test "x$prefix" = xNONE && prefix=$ac_default_prefix
- test "x$exec_prefix" = xNONE && exec_prefix='${prefix}'
- imgdir=`eval echo ${libdir}/squeak`
- expanded_relative_imgdir=`eval echo lib/squeak/${VM_VERSION}`
--plgdir='${imgdir}/`${blddir}/getversion VERSION_TAG`'
-+plgdir=`eval echo '${imgdir}'/${VM_VERSION}`
- 
- AC_SUBST(imgdir)
- AC_SUBST(expanded_relative_imgdir)
---- a/platforms/unix/config/inisqueak.in
-+++ b/platforms/unix/config/inisqueak.in
-@@ -32,6 +32,7 @@
- 
- MAJOR=@SQ_MAJOR@
- VERSION=@SQ_VERSION@
-+SRC_VERSION=@SQ_SRC_VERSION@
- 
- prefix=@prefix@
- exec_prefix=@exec_prefix@
-@@ -77,7 +78,7 @@ if test "$1" != ""; then
- fi
- 
- SQUEAK=${bindir}/squeak
--SOURCES=SqueakV${MAJOR}.sources
-+SOURCES=SqueakV${SRC_VERSION}.sources
- IMAGE=squeak.image.gz
- CHANGES=squeak.changes.gz
- 
---- a/platforms/unix/config/make.cfg.in
-+++ b/platforms/unix/config/make.cfg.in
-@@ -96,6 +96,16 @@ X_INCLUDES=	@X_INCLUDES@
- X_LIBS=		@X_LIBS@
- 
- 
-+SQ_MAJOR=	@SQ_MAJOR@
-+SQ_MINOR=	@SQ_MINOR@
-+SQ_UPDATE=	@SQ_UPDATE@
-+SQ_VERSION=	@SQ_VERSION@
-+SQ_SRC_VERSION=	@SQ_SRC_VERSION@
-+VM_MAJOR=	@VM_MAJOR@
-+VM_MINOR=	@VM_MINOR@
-+VM_RELEASE=	@VM_RELEASE@
-+VM_VERSION=	@VM_VERSION@
-+
- INTERP=		@INTERP@
- 
- VM_APP_ICONS=	@VM_APP_ICONS@
diff --git a/pkgs/development/compilers/squeak/squeak-plugins-discovery.patch b/pkgs/development/compilers/squeak/squeak-plugins-discovery.patch
deleted file mode 100644
index 8d1aa20a6f35..000000000000
--- a/pkgs/development/compilers/squeak/squeak-plugins-discovery.patch
+++ /dev/null
@@ -1,34 +0,0 @@
---- a/platforms/unix/plugins/UnicodePlugin/Makefile.inc
-+++ b/platforms/unix/plugins/UnicodePlugin/Makefile.inc
-@@ -1,2 +1,2 @@
--XCPPFLAGS=	-I/usr/include/cairo -I/usr/include/pango-1.0 -I/usr/include/glib-2.0  -I/usr/lib/glib-2.0/include -I/usr/lib/arm-linux-gnueabihf/glib-2.0/include -I/usr/lib/i386-linux-gnu/glib-2.0/include
-+XCPPFLAGS=	[unicode_plugin_cflags]
--XLDFLAGS= -lpangocairo-1.0 -lcairo -lpango-1.0 -lgobject-2.0 -lglib-2.0
-+XLDFLAGS=	[unicode_plugin_libs]
---- a/platforms/unix/plugins/UnicodePlugin/acinclude.m4
-+++ b/platforms/unix/plugins/UnicodePlugin/acinclude.m4
-@@ -2,9 +2,14 @@
- 
- AC_MSG_CHECKING([for PangoCairo libraries])
- save_CPPFLAGS="$CPPFLAGS"
--CPPFLAGS="-I/usr/include/cairo -I/usr/include/pango-1.0 -I/usr/include/glib-2.0 -I/usr/lib/glib-2.0/include -I/usr/lib/arm-linux-gnueabihf/glib-2.0/include -I/usr/lib/i386-linux-gnu/glib-2.0/include"
-+CPPFLAGS=`pkg-config --cflags glib-2.0 pangocairo`
- AC_TRY_COMPILE([#include <pango/pangocairo.h>],[{}],[
-   AC_MSG_RESULT(yes)
-+  PKG_CHECK_MODULES([UNICODE_PLUGIN],[glib-2.0 pangocairo])
-+  AC_SUBST([UNICODE_PLUGIN_CFLAGS])
-+  AC_SUBST([UNICODE_PLUGIN_LIBS])
-+  AC_PLUGIN_DEFINE_UNQUOTED([unicode_plugin_cflags],[$UNICODE_PLUGIN_CFLAGS])
-+  AC_PLUGIN_DEFINE_UNQUOTED([unicode_plugin_libs],[$UNICODE_PLUGIN_LIBS])
- ],[
-   AC_MSG_RESULT(no)
-   AC_PLUGIN_DISABLE
---- a/platforms/unix/plugins/XDisplayControlPlugin/acinclude.m4
-+++ b/platforms/unix/plugins/XDisplayControlPlugin/acinclude.m4
-@@ -1,5 +1,3 @@
- # Require X11
- 
--AC_CHECK_LIB(X11,XOpenDisplay,
--  [AC_PLUGIN_USE_LIB(X11)],
--  [AC_PLUGIN_DISABLE])
-+AC_PLUGIN_CHECK_LIB(X11,XOpenDisplay)
diff --git a/pkgs/development/compilers/squeak/squeak-squeaksh-nixpkgs.patch b/pkgs/development/compilers/squeak/squeak-squeaksh-nixpkgs.patch
deleted file mode 100644
index e5fa380676f2..000000000000
--- a/pkgs/development/compilers/squeak/squeak-squeaksh-nixpkgs.patch
+++ /dev/null
@@ -1,40 +0,0 @@
---- a/platforms/unix/config/bin.squeak.sh.in
-+++ b/platforms/unix/config/bin.squeak.sh.in
-@@ -1,7 +1,7 @@
- #!/bin/sh
- # Run the VM, setting SQUEAK_PLUGINS if unset to the VM's containing directory
- # if unset, and ensuring LD_LIBRARY_PATH includes the VM's containing directory.
--BIN=`/usr/bin/dirname "$0"`/../@expanded_relative_imgdir@
-+BIN=`dirname "$0"`/../@expanded_relative_imgdir@
- GDB=
- if [ "${SQUEAK_PLUGINS-unset}" = unset ]; then
-        export SQUEAK_PLUGINS="$BIN"
-@@ -26,7 +26,7 @@ fi
- # libc (e.g. through the FFI) then it must use the same version that the VM uses
- # and so it should take precedence over /lib libc.  This is done by setting
- # LD_LIBRARY_PATH appropriately, based on ldd's idea of the libc use by the VM.
--LIBC_SO="`/usr/bin/ldd "$BIN/squeak" | /bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
-+LIBC_SO="`@glibc@/bin/ldd "$BIN/squeak" | @gnugrep@/bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
- PLATFORMLIBDIR=`expr "$LIBC_SO" : '\(.*\)/libc.*'`
- 
- if [ "$PLATFORMLIBDIR" = "" ]; then
---- a/platforms/unix/config/squeak.sh.in
-+++ b/platforms/unix/config/squeak.sh.in
-@@ -1,7 +1,7 @@
- #!/bin/sh
- # Run the VM, setting SQUEAK_PLUGINS if unset to the VM's containing directory
- # if unset, and ensuring LD_LIBRARY_PATH includes the VM's containing directory.
--BIN=`/usr/bin/dirname "$0"`/@expanded_relative_imgdir@
-+BIN=`dirname "$0"`/@expanded_relative_imgdir@
- GDB=
- if [ "${SQUEAK_PLUGINS-unset}" = unset ]; then
-        export SQUEAK_PLUGINS="$BIN"
-@@ -26,7 +26,7 @@ fi
- # libc (e.g. through the FFI) then it must use the same version that the VM uses
- # and so it should take precedence over /lib libc.  This is done by setting
- # LD_LIBRARY_PATH appropriately, based on ldd's idea of the libc use by the VM.
--LIBC_SO="`/usr/bin/ldd "$BIN/squeak" | /bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
-+LIBC_SO="`@glibc@/bin/ldd "$BIN/squeak" | @gnugrep@/bin/fgrep /libc. | sed 's/^.*=> \([^ ]*\).*/\1/'`"
- PLATFORMLIBDIR=`expr "$LIBC_SO" : '\(.*\)/libc.*'`
- 
- if [ "$PLATFORMLIBDIR" = "" ]; then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e24d343e086c..1f07cbb3cf45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3747,8 +3747,6 @@ with pkgs;
     coursier = coursier.override { jre = jdk8; };
   };
 
-  squeak = callPackage ../development/compilers/squeak { };
-
   swiftPackages = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages)
     fetchSwiftPMDeps
