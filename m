From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pkgs.xorg: formatted overrides.nix
Date: Wed, 26 Jun 2024 00:28:09 +0000
Message-ID: <322521.patch.c025c57fbe34@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/c025c57fbe34894ae00c99d70d1465c5ce9e5c61
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 1397 +++++++++++++++++----------
 1 file changed, 898 insertions(+), 499 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index cd7e116c17d5..4ae48decb09a 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1,71 +1,141 @@
-{ callPackage,
-  lib, stdenv, makeWrapper, fetchurl, fetchpatch, fetchFromGitLab, buildPackages,
-  automake, autoconf, libiconv, libtool, intltool, gettext, python3, perl,
-  freetype, tradcpp, fontconfig, meson, ninja, ed, fontforge,
-  libGL, spice-protocol, zlib, libGLU, dbus, libunwind, libdrm, netbsd,
-  ncompress, updateAutotoolsGnuConfigScriptsHook,
-  mesa, udev, bootstrap_cmds, bison, flex, clangStdenv, autoreconfHook,
-  mcpp, libepoxy, openssl, pkg-config, llvm, libxslt, libxcrypt, hwdata,
-  ApplicationServices, Carbon, Cocoa, Xplugin,
-  xorg, windows
+{
+  callPackage,
+  lib,
+  stdenv,
+  makeWrapper,
+  fetchurl,
+  fetchpatch,
+  fetchFromGitLab,
+  buildPackages,
+  automake,
+  autoconf,
+  libiconv,
+  libtool,
+  intltool,
+  gettext,
+  python3,
+  perl,
+  freetype,
+  tradcpp,
+  fontconfig,
+  meson,
+  ninja,
+  ed,
+  fontforge,
+  libGL,
+  spice-protocol,
+  zlib,
+  libGLU,
+  dbus,
+  libunwind,
+  libdrm,
+  netbsd,
+  ncompress,
+  updateAutotoolsGnuConfigScriptsHook,
+  mesa,
+  udev,
+  bootstrap_cmds,
+  bison,
+  flex,
+  clangStdenv,
+  autoreconfHook,
+  mcpp,
+  libepoxy,
+  openssl,
+  pkg-config,
+  llvm,
+  libxslt,
+  libxcrypt,
+  hwdata,
+  ApplicationServices,
+  Carbon,
+  Cocoa,
+  Xplugin,
+  xorg,
+  windows,
 }:
 
 let
   inherit (stdenv) isDarwin;
 
-  malloc0ReturnsNullCrossFlag = lib.optional
-    (stdenv.hostPlatform != stdenv.buildPlatform)
-    "--enable-malloc0returnsnull";
-
-  addMainProgram = pkg: { mainProgram ? pkg.pname }: pkg.overrideAttrs (attrs: {
-    meta = attrs.meta // { inherit mainProgram; };
-  });
+  malloc0ReturnsNullCrossFlag = lib.optional (
+    stdenv.hostPlatform != stdenv.buildPlatform
+  ) "--enable-malloc0returnsnull";
+
+  addMainProgram =
+    pkg:
+    {
+      mainProgram ? pkg.pname,
+    }:
+    pkg.overrideAttrs (attrs: {
+      meta = attrs.meta // {
+        inherit mainProgram;
+      };
+    });
 
-  brokenOnDarwin = pkg: pkg.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; };
-  });
+  brokenOnDarwin =
+    pkg:
+    pkg.overrideAttrs (attrs: {
+      meta = attrs.meta // {
+        broken = isDarwin;
+      };
+    });
 in
 self: super:
 {
-  wrapWithXFileSearchPathHook = callPackage ({ makeBinaryWrapper, makeSetupHook, writeScript }: makeSetupHook {
-      name = "wrapWithXFileSearchPathHook";
-      propagatedBuildInputs = [ makeBinaryWrapper ];
-    } (writeScript "wrapWithXFileSearchPathHook.sh" ''
-      wrapWithXFileSearchPath() {
-        paths=(
-          "$out/share/X11/%T/%N"
-          "$out/include/X11/%T/%N"
-          "${xorg.xbitmaps}/include/X11/%T/%N"
-        )
-        for exe in $out/bin/*; do
-          wrapProgram "$exe" \
-            --suffix XFILESEARCHPATH : $(IFS=:; echo "''${paths[*]}")
-        done
+  wrapWithXFileSearchPathHook = callPackage (
+    {
+      makeBinaryWrapper,
+      makeSetupHook,
+      writeScript,
+    }:
+    makeSetupHook
+      {
+        name = "wrapWithXFileSearchPathHook";
+        propagatedBuildInputs = [ makeBinaryWrapper ];
       }
-      postInstallHooks+=(wrapWithXFileSearchPath)
-  '')) {};
+      (
+        writeScript "wrapWithXFileSearchPathHook.sh" ''
+          wrapWithXFileSearchPath() {
+            paths=(
+              "$out/share/X11/%T/%N"
+              "$out/include/X11/%T/%N"
+              "${xorg.xbitmaps}/include/X11/%T/%N"
+            )
+            for exe in $out/bin/*; do
+              wrapProgram "$exe" \
+                --suffix XFILESEARCHPATH : $(IFS=:; echo "''${paths[*]}")
+            done
+          }
+          postInstallHooks+=(wrapWithXFileSearchPath)
+        ''
+      )
+  ) { };
 
   appres = addMainProgram super.appres { };
 
   bdftopcf = super.bdftopcf.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
-    meta = attrs.meta // { mainProgram = "bdftopcf"; };
+    meta = attrs.meta // {
+      mainProgram = "bdftopcf";
+    };
   });
 
   bitmap = addMainProgram super.bitmap { };
 
   editres = super.editres.overrideAttrs (attrs: {
     hardeningDisable = [ "format" ];
-    meta = attrs.meta // { mainProgram = "editres"; };
+    meta = attrs.meta // {
+      mainProgram = "editres";
+    };
   });
 
   fontmiscmisc = super.fontmiscmisc.overrideAttrs (attrs: {
-    postInstall =
-      ''
-        ALIASFILE=${xorg.fontalias}/share/fonts/X11/misc/fonts.alias
-        test -f $ALIASFILE
-        cp $ALIASFILE $out/lib/X11/fonts/misc/fonts.alias
-      '';
+    postInstall = ''
+      ALIASFILE=${xorg.fontalias}/share/fonts/X11/misc/fonts.alias
+      test -f $ALIASFILE
+      cp $ALIASFILE $out/lib/X11/fonts/misc/fonts.alias
+    '';
   });
 
   fonttosfnt = super.fonttosfnt.overrideAttrs (attrs: {
@@ -82,27 +152,41 @@ self: super:
   imake = super.imake.overrideAttrs (attrs: {
     inherit (xorg) xorgcffiles;
     x11BuildHook = ./imake.sh;
-    patches = [./imake.patch ./imake-cc-wrapper-uberhack.patch];
+    patches = [
+      ./imake.patch
+      ./imake-cc-wrapper-uberhack.patch
+    ];
     setupHook = ./imake-setup-hook.sh;
-    CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${if stdenv.isDarwin
-      then "${tradcpp}/bin/cpp"
-      else "gcc"}\"'";
+    CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${if stdenv.isDarwin then "${tradcpp}/bin/cpp" else "gcc"}\"'";
 
-    configureFlags = attrs.configureFlags or [] ++ [ "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp" ];
+    configureFlags = attrs.configureFlags or [ ] ++ [
+      "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
+    ];
 
     inherit tradcpp;
 
-    meta = attrs.meta // { mainProgram = "imake"; };
+    meta = attrs.meta // {
+      mainProgram = "imake";
+    };
   });
 
   mkfontdir = xorg.mkfontscale;
 
   libxcb = super.libxcb.overrideAttrs (attrs: {
     # $dev/include/xcb/xcb.h includes pthread.h
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64_pthreads;
-    configureFlags = [ "--enable-xkb" "--enable-xinput" ]
-      ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
-    outputs = [ "out" "dev" "man" "doc" ];
+    propagatedBuildInputs =
+      attrs.propagatedBuildInputs or [ ]
+      ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64_pthreads;
+    configureFlags = [
+      "--enable-xkb"
+      "--enable-xinput"
+    ] ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
+    outputs = [
+      "out"
+      "dev"
+      "man"
+      "doc"
+    ];
     meta = attrs.meta // {
       pkgConfigModules = [
         "xcb-composite"
@@ -134,25 +218,32 @@ self: super:
     };
   });
 
-  libxcvt = super.libxcvt.overrideAttrs ({ meta ? {}, ... }: {
-    meta = meta // {
-      homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcvt";
-      mainProgram = "cvt";
-      badPlatforms = meta.badPlatforms or [] ++ [
-        lib.systems.inspect.platformPatterns.isStatic
-      ];
-    };
-  });
+  libxcvt = super.libxcvt.overrideAttrs (
+    {
+      meta ? { },
+      ...
+    }:
+    {
+      meta = meta // {
+        homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcvt";
+        mainProgram = "cvt";
+        badPlatforms = meta.badPlatforms or [ ] ++ [ lib.systems.inspect.platformPatterns.isStatic ];
+      };
+    }
+  );
 
   libX11 = super.libX11.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "man" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    depsBuildBuild = [
-      buildPackages.stdenv.cc
-    ] ++ lib.optionals stdenv.hostPlatform.isStatic [
-      (xorg.buildPackages.stdenv.cc.libc.static or null)
+    outputs = [
+      "out"
+      "dev"
+      "man"
     ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    depsBuildBuild =
+      [ buildPackages.stdenv.cc ]
+      ++ lib.optionals stdenv.hostPlatform.isStatic [
+        (xorg.buildPackages.stdenv.cc.libc.static or null)
+      ];
     preConfigure = ''
       sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
     '';
@@ -161,7 +252,7 @@ self: super:
       rm -rf $out/share/doc
     '';
     CPP = lib.optionalString stdenv.isDarwin "clang -E -";
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
   libAppleWM = super.libAppleWM.overrideAttrs (attrs: {
@@ -172,12 +263,19 @@ self: super:
   });
 
   libXau = super.libXau.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
   libXdmcp = super.libXdmcp.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
     meta = attrs.meta // {
       pkgConfigModules = [ "xdmcp" ];
     };
@@ -190,48 +288,48 @@ self: super:
   });
 
   libXfont = super.libXfont.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ freetype ]; # propagate link reqs. like bzip2
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ freetype ]; # propagate link reqs. like bzip2
     # prevents "misaligned_stack_error_entering_dyld_stub_binder"
     configureFlags = lib.optional isDarwin "CFLAGS=-O0";
   });
 
   libXxf86vm = super.libXxf86vm.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    outputs = [
+      "out"
+      "dev"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
   libXxf86dga = super.libXxf86dga.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
   libXxf86misc = super.libXxf86misc.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
   libdmx = super.libdmx.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
   libFS = super.libFS.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
   libWindowsWM = super.libWindowsWM.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
   listres = addMainProgram super.listres { };
 
   xdpyinfo = super.xdpyinfo.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    preConfigure = attrs.preConfigure or ""
-    # missing transitive dependencies
-    + lib.optionalString stdenv.hostPlatform.isStatic ''
-      export NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -lXau -lXdmcp"
-    '';
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    preConfigure =
+      attrs.preConfigure or ""
+      # missing transitive dependencies
+      + lib.optionalString stdenv.hostPlatform.isStatic ''
+        export NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -lXau -lXdmcp"
+      '';
     meta = attrs.meta // {
       mainProgram = "xdpyinfo";
     };
@@ -239,12 +337,19 @@ self: super:
 
   xdm = super.xdm.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ libxcrypt ];
-    configureFlags = attrs.configureFlags or [] ++ [
-      "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
-    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
-      # checking for /dev/urandom... configure: error: cannot check for file existence when cross compiling
-      [ "ac_cv_file__dev_urandom=true" "ac_cv_file__dev_random=true" ];
-    meta = attrs.meta // { mainProgram = "xdm"; };
+    configureFlags =
+      attrs.configureFlags or [ ]
+      ++ [ "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp" ]
+      ++
+        lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
+          # checking for /dev/urandom... configure: error: cannot check for file existence when cross compiling
+          [
+            "ac_cv_file__dev_urandom=true"
+            "ac_cv_file__dev_random=true"
+          ];
+    meta = attrs.meta // {
+      mainProgram = "xdm";
+    };
   });
 
   # Propagate some build inputs because of header file dependencies.
@@ -254,13 +359,16 @@ self: super:
     preConfigure = ''
       sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
     '';
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libSM ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libSM ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     CPP = if stdenv.isDarwin then "clang -E -" else "${stdenv.cc.targetPrefix}cc -E -";
     outputDoc = "devdoc";
-    outputs = [ "out" "dev" "devdoc" ];
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
   });
 
   luit = super.luit.overrideAttrs (attrs: {
@@ -268,37 +376,62 @@ self: super:
     # Once the bug is fixed upstream, this can be removed.
     configureFlags = [ "--disable-selective-werror" ];
 
-    buildInputs = attrs.buildInputs ++ [libiconv];
-    meta = attrs.meta // { mainProgram = "luit"; };
+    buildInputs = attrs.buildInputs ++ [ libiconv ];
+    meta = attrs.meta // {
+      mainProgram = "luit";
+    };
   });
 
   libICE = super.libICE.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
   });
 
   libXcomposite = super.libXcomposite.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes ];
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXfixes ];
   });
 
   libXaw = super.libXaw.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "devdoc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXmu ];
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXmu ];
   });
 
   libXcursor = super.libXcursor.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
   libXdamage = super.libXdamage.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
   libXft = super.libXft.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXrender freetype fontconfig ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
+      xorg.libXrender
+      freetype
+      fontconfig
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
 
     # the include files need ft2build.h, and Requires.private isn't enough for us
     postInstall = ''
@@ -310,108 +443,182 @@ self: super:
   });
 
   libXext = super.libXext.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "man" "doc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto xorg.libXau ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    outputs = [
+      "out"
+      "dev"
+      "man"
+      "doc"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
+      xorg.xorgproto
+      xorg.libXau
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
   libXfixes = super.libXfixes.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
   libXi = super.libXi.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "man" "doc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes xorg.libXext ];
-    configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      "xorg_cv_malloc0_returns_null=no"
-    ] ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
+    outputs = [
+      "out"
+      "dev"
+      "man"
+      "doc"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
+      xorg.libXfixes
+      xorg.libXext
+    ];
+    configureFlags =
+      lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "xorg_cv_malloc0_returns_null=no" ]
+      ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
   });
 
   libXinerama = super.libXinerama.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    outputs = [
+      "out"
+      "dev"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
   libXmu = super.libXmu.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
     buildFlags = [ "BITMAP_DEFINES='-DBITMAPDIR=\"/no-such-path\"'" ];
   });
 
   libXrandr = super.libXrandr.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXrender ];
+    outputs = [
+      "out"
+      "dev"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXrender ];
   });
 
   libSM = super.libSM.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libICE ];
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libICE ];
   });
 
   libXrender = super.libXrender.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
   libXres = super.libXres.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "devdoc" ];
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
     buildInputs = with xorg; attrs.buildInputs ++ [ utilmacros ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
   libXScrnSaver = super.libXScrnSaver.overrideAttrs (attrs: {
     buildInputs = with xorg; attrs.buildInputs ++ [ utilmacros ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
   libXv = super.libXv.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "devdoc" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
   libXvMC = super.libXvMC.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    buildInputs = attrs.buildInputs ++ [xorg.xorgproto];
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
   });
 
   libXp = super.libXp.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
   libXpm = super.libXpm.overrideAttrs (attrs: {
-    outputs = [ "bin" "dev" "out" ]; # tiny man in $bin
+    outputs = [
+      "bin"
+      "dev"
+      "out"
+    ]; # tiny man in $bin
     patchPhase = "sed -i '/USE_GETTEXT_TRUE/d' sxpm/Makefile.in cxpm/Makefile.in";
     XPM_PATH_COMPRESS = lib.makeBinPath [ ncompress ];
-    meta = attrs.meta // { mainProgram = "sxpm"; };
+    meta = attrs.meta // {
+      mainProgram = "sxpm";
+    };
   });
 
   libXpresent = super.libXpresent.overrideAttrs (attrs: {
-    buildInputs = with xorg; attrs.buildInputs ++ [ libXext libXfixes libXrandr ];
+    buildInputs =
+      with xorg;
+      attrs.buildInputs
+      ++ [
+        libXext
+        libXfixes
+        libXrandr
+      ];
   });
 
   libxkbfile = super.libxkbfile.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to avoid propagation
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to avoid propagation
   });
 
   libxshmfence = super.libxshmfence.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to avoid propagation
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to avoid propagation
   });
 
   libpciaccess = super.libpciaccess.overrideAttrs (attrs: {
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [ meson ninja ];
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      meson
+      ninja
+    ];
 
-    buildInputs = attrs.buildInputs ++ [ zlib ]
-      ++ lib.optionals stdenv.hostPlatform.isNetBSD (with netbsd; [ libarch libpci ]);
+    buildInputs =
+      attrs.buildInputs
+      ++ [ zlib ]
+      ++ lib.optionals stdenv.hostPlatform.isNetBSD (
+        with netbsd;
+        [
+          libarch
+          libpci
+        ]
+      );
 
     mesonFlags = [
       (lib.mesonOption "pci-ids" "${hwdata}/share/hwdata")
@@ -420,8 +627,14 @@ self: super:
 
     meta = attrs.meta // {
       # https://gitlab.freedesktop.org/xorg/lib/libpciaccess/-/blob/master/configure.ac#L108-114
-      platforms = lib.fold (os: ps: ps ++ lib.platforms.${os}) []
-        [ "cygwin" "freebsd" "linux" "netbsd" "openbsd" "illumos" ];
+      platforms = lib.fold (os: ps: ps ++ lib.platforms.${os}) [ ] [
+        "cygwin"
+        "freebsd"
+        "linux"
+        "netbsd"
+        "openbsd"
+        "illumos"
+      ];
       badPlatforms = [
         # mandatory shared library
         lib.systems.inspect.platformPatterns.isStatic
@@ -431,17 +644,20 @@ self: super:
 
   libpthreadstubs = super.libpthreadstubs.overrideAttrs (attrs: {
     # only contains a pkgconfig file on linux and windows
-    meta = attrs.meta // { platforms = lib.platforms.unix ++ lib.platforms.windows; };
+    meta = attrs.meta // {
+      platforms = lib.platforms.unix ++ lib.platforms.windows;
+    };
   });
 
   setxkbmap = super.setxkbmap.overrideAttrs (attrs: {
-    postInstall =
-      ''
-        mkdir -p $out/share/man/man7
-        ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
-        ln -sfn ${xorg.xkeyboardconfig}/share/man/man7/xkeyboard-config.7.gz $out/share/man/man7
-      '';
-    meta = attrs.meta // { mainProgram = "setxkbmap"; };
+    postInstall = ''
+      mkdir -p $out/share/man/man7
+      ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
+      ln -sfn ${xorg.xkeyboardconfig}/share/man/man7/xkeyboard-config.7.gz $out/share/man/man7
+    '';
+    meta = attrs.meta // {
+      mainProgram = "setxkbmap";
+    };
   });
 
   makedepend = addMainProgram super.makedepend { };
@@ -450,69 +666,99 @@ self: super:
   smproxy = addMainProgram super.smproxy { };
   transset = addMainProgram super.transset { };
 
-  utilmacros = super.utilmacros.overrideAttrs (attrs: { # not needed for releases, we propagate the needed tools
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ automake autoconf libtool ];
+  utilmacros = super.utilmacros.overrideAttrs (attrs: {
+    # not needed for releases, we propagate the needed tools
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
+      automake
+      autoconf
+      libtool
+    ];
   });
 
   viewres = addMainProgram super.viewres { };
 
   x11perf = super.x11perf.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [ freetype fontconfig ];
-    meta = attrs.meta // { mainProgram = "x11perf"; };
+    buildInputs = attrs.buildInputs ++ [
+      freetype
+      fontconfig
+    ];
+    meta = attrs.meta // {
+      mainProgram = "x11perf";
+    };
   });
 
   xcalc = addMainProgram super.xcalc { };
 
   xcbutil = super.xcbutil.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
   xcbutilerrors = super.xcbutilerrors.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
   xcbutilcursor = super.xcbutilcursor.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    meta = attrs.meta // { maintainers = [ lib.maintainers.lovek323 ]; };
+    outputs = [
+      "out"
+      "dev"
+    ];
+    meta = attrs.meta // {
+      maintainers = [ lib.maintainers.lovek323 ];
+    };
   });
 
   xcbutilimage = super.xcbutilimage.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
   xcbutilkeysyms = super.xcbutilkeysyms.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
   xcbutilrenderutil = super.xcbutilrenderutil.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
   xcbutilwm = super.xcbutilwm.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
   xf86inputevdev = super.xf86inputevdev.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # to get rid of xorgserver.dev; man is tiny
+    outputs = [
+      "out"
+      "dev"
+    ]; # to get rid of xorgserver.dev; man is tiny
     preBuild = "sed -e '/motion_history_proc/d; /history_size/d;' -i src/*.c";
-    configureFlags = [
-      "--with-sdkdir=${placeholder "dev"}/include/xorg"
-    ];
+    configureFlags = [ "--with-sdkdir=${placeholder "dev"}/include/xorg" ];
   });
 
   xf86inputmouse = super.xf86inputmouse.overrideAttrs (attrs: {
-    configureFlags = [
-      "--with-sdkdir=${placeholder "out"}/include/xorg"
-    ];
+    configureFlags = [ "--with-sdkdir=${placeholder "out"}/include/xorg" ];
     meta = attrs.meta // {
       broken = isDarwin; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputmouse.x86_64-darwin
     };
   });
 
   xf86inputjoystick = super.xf86inputjoystick.overrideAttrs (attrs: {
-    configureFlags = [
-      "--with-sdkdir=${placeholder "out"}/include/xorg"
-    ];
+    configureFlags = [ "--with-sdkdir=${placeholder "out"}/include/xorg" ];
     meta = attrs.meta // {
       broken = isDarwin; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputjoystick.x86_64-darwin
     };
@@ -525,14 +771,18 @@ self: super:
   });
 
   xf86inputlibinput = super.xf86inputlibinput.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = [
-      "--with-sdkdir=${placeholder "dev"}/include/xorg"
+    outputs = [
+      "out"
+      "dev"
     ];
+    configureFlags = [ "--with-sdkdir=${placeholder "dev"}/include/xorg" ];
   });
 
   xf86inputsynaptics = super.xf86inputsynaptics.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # *.pc pulls xorgserver.dev
+    outputs = [
+      "out"
+      "dev"
+    ]; # *.pc pulls xorgserver.dev
     configureFlags = [
       "--with-sdkdir=${placeholder "dev"}/include/xorg"
       "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
@@ -547,7 +797,10 @@ self: super:
     ];
 
     meta = attrs.meta // {
-      platforms = ["i686-linux" "x86_64-linux"];
+      platforms = [
+        "i686-linux"
+        "x86_64-linux"
+      ];
     };
   });
 
@@ -555,18 +808,58 @@ self: super:
   xf86videodummy = brokenOnDarwin super.xf86videodummy; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videodummy.x86_64-darwin
 
   # Obsolete drivers that don't compile anymore.
-  xf86videoark     = super.xf86videoark.overrideAttrs     (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videogeode   = super.xf86videogeode.overrideAttrs   (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videoglide   = super.xf86videoglide.overrideAttrs   (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videoi128    = super.xf86videoi128.overrideAttrs    (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videonewport = super.xf86videonewport.overrideAttrs (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videos3virge = super.xf86videos3virge.overrideAttrs (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videotga     = super.xf86videotga.overrideAttrs     (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videov4l     = super.xf86videov4l.overrideAttrs     (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videovoodoo  = super.xf86videovoodoo.overrideAttrs  (attrs: { meta = attrs.meta // { broken = true; }; });
-  xf86videowsfb    = super.xf86videowsfb.overrideAttrs    (attrs: { meta = attrs.meta // { broken = true; }; });
-
-  xf86videoomap    = super.xf86videoomap.overrideAttrs (attrs: {
+  xf86videoark = super.xf86videoark.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videogeode = super.xf86videogeode.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videoglide = super.xf86videoglide.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videoi128 = super.xf86videoi128.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videonewport = super.xf86videonewport.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videos3virge = super.xf86videos3virge.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videotga = super.xf86videotga.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videov4l = super.xf86videov4l.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videovoodoo = super.xf86videovoodoo.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videowsfb = super.xf86videowsfb.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+
+  xf86videoomap = super.xf86videoomap.overrideAttrs (attrs: {
     env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=format-overflow" ];
   });
 
@@ -576,62 +869,86 @@ self: super:
 
   xf86videonouveau = super.xf86videonouveau.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook ];
-    buildInputs =  attrs.buildInputs ++ [ xorg.utilmacros ];
+    buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
   });
 
   xf86videoglint = super.xf86videoglint.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook ];
-    buildInputs =  attrs.buildInputs ++ [ xorg.utilmacros ];
+    buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
     # https://gitlab.freedesktop.org/xorg/driver/xf86-video-glint/-/issues/1
-    meta = attrs.meta // { broken = true; };
+    meta = attrs.meta // {
+      broken = true;
+    };
   });
 
   xf86videosuncg6 = super.xf86videosuncg6.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosuncg6.x86_64-darwin
+    meta = attrs.meta // {
+      broken = isDarwin;
+    }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosuncg6.x86_64-darwin
   });
 
   xf86videosunffb = super.xf86videosunffb.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunffb.x86_64-darwin
+    meta = attrs.meta // {
+      broken = isDarwin;
+    }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunffb.x86_64-darwin
   });
 
   xf86videosunleo = super.xf86videosunleo.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunleo.x86_64-darwin
+    meta = attrs.meta // {
+      broken = isDarwin;
+    }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunleo.x86_64-darwin
   });
 
   xf86videovmware = super.xf86videovmware.overrideAttrs (attrs: {
-    buildInputs =  attrs.buildInputs ++ [ mesa mesa.driversdev llvm ]; # for libxatracker
+    buildInputs = attrs.buildInputs ++ [
+      mesa
+      mesa.driversdev
+      llvm
+    ]; # for libxatracker
     env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=address" ]; # gcc12
     meta = attrs.meta // {
-      platforms = ["i686-linux" "x86_64-linux"];
+      platforms = [
+        "i686-linux"
+        "x86_64-linux"
+      ];
     };
   });
 
   xf86videoqxl = super.xf86videoqxl.overrideAttrs (attrs: {
-    buildInputs =  attrs.buildInputs ++ [ spice-protocol ];
+    buildInputs = attrs.buildInputs ++ [ spice-protocol ];
   });
 
   xf86videosiliconmotion = super.xf86videosiliconmotion.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      platforms = ["i686-linux" "x86_64-linux"];
+      platforms = [
+        "i686-linux"
+        "x86_64-linux"
+      ];
     };
   });
 
   xdriinfo = super.xdriinfo.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [libGL];
-    meta = attrs.meta // { mainProgram = "xdriinfo"; };
+    buildInputs = attrs.buildInputs ++ [ libGL ];
+    meta = attrs.meta // {
+      mainProgram = "xdriinfo";
+    };
   });
 
   xev = addMainProgram super.xev { };
   xeyes = addMainProgram super.xeyes { };
 
   xvinfo = super.xvinfo.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [xorg.libXext];
-    meta = attrs.meta // { mainProgram = "xvinfo"; };
+    buildInputs = attrs.buildInputs ++ [ xorg.libXext ];
+    meta = attrs.meta // {
+      mainProgram = "xvinfo";
+    };
   });
 
   xkbcomp = super.xkbcomp.overrideAttrs (attrs: {
     configureFlags = [ "--with-xkb-config-root=${xorg.xkeyboardconfig}/share/X11/xkb" ];
-    meta = attrs.meta // { mainProgram = "xkbcomp"; };
+    meta = attrs.meta // {
+      mainProgram = "xkbcomp";
+    };
   });
 
   xkeyboardconfig = super.xkeyboardconfig.overrideAttrs (attrs: {
@@ -646,9 +963,7 @@ self: super:
       libxslt # xsltproc
       gettext # msgfmt
     ];
-    mesonFlags = [
-      (lib.mesonBool "xorg-rules-symlinks" true)
-    ];
+    mesonFlags = [ (lib.mesonBool "xorg-rules-symlinks" true) ];
     # 1: compatibility for X11/xkb location
     # 2: I think pkg-config/ is supposed to be in /lib/
     postInstall = ''
@@ -659,59 +974,63 @@ self: super:
 
   # xkeyboardconfig variant extensible with custom layouts.
   # See nixos/modules/services/x11/extra-layouts.nix
-  xkeyboardconfig_custom = { layouts ? { } }:
-  let
-    patchIn = name: layout:
-    with layout;
-    with lib;
-    ''
-        # install layout files
-        ${optionalString (compatFile   != null) "cp '${compatFile}'   'compat/${name}'"}
-        ${optionalString (geometryFile != null) "cp '${geometryFile}' 'geometry/${name}'"}
-        ${optionalString (keycodesFile != null) "cp '${keycodesFile}' 'keycodes/${name}'"}
-        ${optionalString (symbolsFile  != null) "cp '${symbolsFile}'  'symbols/${name}'"}
-        ${optionalString (typesFile    != null) "cp '${typesFile}'    'types/${name}'"}
-
-        # add model description
-        ${ed}/bin/ed -v rules/base.xml <<EOF
-        /<\/modelList>
-        -
-        a
-        <model>
-          <configItem>
-            <name>${name}</name>
-            <description>${layout.description}</description>
-            <vendor>${layout.description}</vendor>
-          </configItem>
-        </model>
-        .
-        w
-        EOF
-
-        # add layout description
-        ${ed}/bin/ed -v rules/base.xml <<EOF
-        /<\/layoutList>
-        -
-        a
-        <layout>
-          <configItem>
-            <name>${name}</name>
-            <shortDescription>${name}</shortDescription>
-            <description>${layout.description}</description>
-            <languageList>
-              ${concatMapStrings (lang: "<iso639Id>${lang}</iso639Id>\n") layout.languages}
-            </languageList>
-          </configItem>
-          <variantList/>
-        </layout>
-        .
-        w
-        EOF
-    '';
-  in
+  xkeyboardconfig_custom =
+    {
+      layouts ? { },
+    }:
+    let
+      patchIn =
+        name: layout:
+        with layout;
+        with lib;
+        ''
+          # install layout files
+          ${optionalString (compatFile != null) "cp '${compatFile}'   'compat/${name}'"}
+          ${optionalString (geometryFile != null) "cp '${geometryFile}' 'geometry/${name}'"}
+          ${optionalString (keycodesFile != null) "cp '${keycodesFile}' 'keycodes/${name}'"}
+          ${optionalString (symbolsFile != null) "cp '${symbolsFile}'  'symbols/${name}'"}
+          ${optionalString (typesFile != null) "cp '${typesFile}'    'types/${name}'"}
+
+          # add model description
+          ${ed}/bin/ed -v rules/base.xml <<EOF
+          /<\/modelList>
+          -
+          a
+          <model>
+            <configItem>
+              <name>${name}</name>
+              <description>${layout.description}</description>
+              <vendor>${layout.description}</vendor>
+            </configItem>
+          </model>
+          .
+          w
+          EOF
+
+          # add layout description
+          ${ed}/bin/ed -v rules/base.xml <<EOF
+          /<\/layoutList>
+          -
+          a
+          <layout>
+            <configItem>
+              <name>${name}</name>
+              <shortDescription>${name}</shortDescription>
+              <description>${layout.description}</description>
+              <languageList>
+                ${concatMapStrings (lang: "<iso639Id>${lang}</iso639Id>\n") layout.languages}
+              </languageList>
+            </configItem>
+            <variantList/>
+          </layout>
+          .
+          w
+          EOF
+        '';
+    in
     xorg.xkeyboardconfig.overrideAttrs (old: {
       buildInputs = old.buildInputs ++ [ automake ];
-      postPatch   = with lib; concatStrings (mapAttrsToList patchIn layouts);
+      postPatch = with lib; concatStrings (mapAttrsToList patchIn layouts);
     });
 
   xlsfonts = super.xlsfonts.overrideAttrs (attrs: {
@@ -722,9 +1041,12 @@ self: super:
   });
 
   xorgproto = super.xorgproto.overrideAttrs (attrs: {
-    buildInputs = [];
-    propagatedBuildInputs = [];
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [ meson ninja ];
+    buildInputs = [ ];
+    propagatedBuildInputs = [ ];
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      meson
+      ninja
+    ];
     # adds support for printproto needed for libXp
     mesonFlags = [ "-Dlegacy=true" ];
 
@@ -734,178 +1056,223 @@ self: super:
         sha256 = "sha256-Izzz9In53W7CC++k1bLr78iSrmxpFm1cH8qcSpptoUQ=";
       })
     ];
-    meta = attrs.meta // { platforms = lib.platforms.unix ++ lib.platforms.windows; };
+    meta = attrs.meta // {
+      platforms = lib.platforms.unix ++ lib.platforms.windows;
+    };
   });
 
-  xorgserver = with xorg; super.xorgserver.overrideAttrs (attrs_passed:
-    let
-      attrs = attrs_passed // {
-        buildInputs = attrs_passed.buildInputs ++
-          lib.optional (libdrm != null) libdrm.dev;
-        postPatch = ''
-          for i in dri3/*.c
-          do
-            sed -i -e "s|#include <drm_fourcc.h>|#include <libdrm/drm_fourcc.h>|" $i
-          done
-        '';
-        meta = attrs_passed.meta // { mainProgram = "X"; };
-      };
-    in attrs //
-    (let
-      version = lib.getVersion attrs;
-      commonBuildInputs = attrs.buildInputs ++ [ xtrans libxcvt ];
-      commonPropagatedBuildInputs = [
-        dbus libGL libGLU libXext libXfont libXfont2 libepoxy libunwind
-        libxshmfence pixman xorgproto zlib
-      ];
-      # XQuartz requires two compilations: the first to get X / XQuartz,
-      # and the second to get Xvfb, Xnest, etc.
-      darwinOtherX = xorgserver.overrideAttrs (oldAttrs: {
-        configureFlags = oldAttrs.configureFlags ++ [
-          "--disable-xquartz"
-          "--enable-xorg"
-          "--enable-xvfb"
-          "--enable-xnest"
-          "--enable-kdrive"
-        ];
-        postInstall = ":"; # prevent infinite recursion
-      });
-
-      fpgit = commit: sha256: name: fetchpatch (
-        {
-          url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/${commit}.diff";
-          inherit sha256;
-        } // lib.optionalAttrs (name != null) {
-            name = name + ".patch";
-          }
-      );
-    in
-      if (!isDarwin)
-      then {
-        outputs = [ "out" "dev" ];
-        patches = [
-          # The build process tries to create the specified logdir when building.
-          #
-          # We set it to /var/log which can't be touched from inside the sandbox causing the build to hard-fail
-          ./dont-create-logdir-during-build.patch
-        ];
-        buildInputs = commonBuildInputs ++ [ libdrm mesa ];
-        propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ libpciaccess ] ++ commonPropagatedBuildInputs ++ lib.optionals stdenv.isLinux [
-          udev
-        ];
-        depsBuildBuild = [ buildPackages.stdenv.cc ];
-        prePatch = lib.optionalString stdenv.hostPlatform.isMusl ''
-          export CFLAGS+=" -D__uid_t=uid_t -D__gid_t=gid_t"
-        '';
-        configureFlags = [
-          "--enable-kdrive"             # not built by default
-          "--enable-xephyr"
-          "--enable-xcsecurity"         # enable SECURITY extension
-          "--with-default-font-path="   # there were only paths containing "${prefix}",
-                                        # and there are no fonts in this package anyway
-          "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
-          "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
-          "--with-xkb-output=$out/share/X11/xkb/compiled"
-          "--with-log-dir=/var/log"
-          "--enable-glamor"
-          "--with-os-name=Nix" # r13y, embeds the build machine's kernel version otherwise
-        ] ++ lib.optionals stdenv.hostPlatform.isMusl [
-          "--disable-tls"
-        ];
-
-        env.NIX_CFLAGS_COMPILE = toString [
-          # Needed with GCC 12
-          "-Wno-error=array-bounds"
-        ];
-
-        postInstall = ''
-          rm -fr $out/share/X11/xkb/compiled # otherwise X will try to write in it
-          ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others
-            cd "$dev"
-            for f in include/xorg/*.h; do
-              sed "1i#line 1 \"${attrs.pname}-${attrs.version}/$f\"" -i "$f"
+  xorgserver =
+    with xorg;
+    super.xorgserver.overrideAttrs (
+      attrs_passed:
+      let
+        attrs = attrs_passed // {
+          buildInputs = attrs_passed.buildInputs ++ lib.optional (libdrm != null) libdrm.dev;
+          postPatch = ''
+            for i in dri3/*.c
+            do
+              sed -i -e "s|#include <drm_fourcc.h>|#include <libdrm/drm_fourcc.h>|" $i
             done
-          )
-        '';
-        passthru = attrs.passthru // {
-          inherit version; # needed by virtualbox guest additions
+          '';
+          meta = attrs_passed.meta // {
+            mainProgram = "X";
+          };
         };
-      } else {
-        nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook bootstrap_cmds xorg.utilmacros xorg.fontutil ];
-        buildInputs = commonBuildInputs ++ [
-          bootstrap_cmds automake autoconf
-          Xplugin Carbon Cocoa
-        ];
-        propagatedBuildInputs = commonPropagatedBuildInputs ++ [
-          libAppleWM xorgproto
-        ];
-
-        patches = [
-          # XQuartz patchset
-          (fetchpatch {
-            url = "https://github.com/XQuartz/xorg-server/commit/e88fd6d785d5be477d5598e70d105ffb804771aa.patch";
-            sha256 = "1q0a30m1qj6ai924afz490xhack7rg4q3iig2gxsjjh98snikr1k";
-            name = "use-cppflags-not-cflags.patch";
-          })
-          (fetchpatch {
-            url = "https://github.com/XQuartz/xorg-server/commit/75ee9649bcfe937ac08e03e82fd45d9e18110ef4.patch";
-            sha256 = "1vlfylm011y00j8mig9zy6gk9bw2b4ilw2qlsc6la49zi3k0i9fg";
-            name = "use-old-mitrapezoids-and-mitriangles-routines.patch";
-          })
-          (fetchpatch {
-            url = "https://github.com/XQuartz/xorg-server/commit/c58f47415be79a6564a9b1b2a62c2bf866141e73.patch";
-            sha256 = "19sisqzw8x2ml4lfrwfvavc2jfyq2bj5xcf83z89jdxg8g1gdd1i";
-            name = "revert-fb-changes-1.patch";
-          })
-          (fetchpatch {
-            url = "https://github.com/XQuartz/xorg-server/commit/56e6f1f099d2821e5002b9b05b715e7b251c0c97.patch";
-            sha256 = "0zm9g0g1jvy79sgkvy0rjm6ywrdba2xjd1nsnjbxjccckbr6i396";
-            name = "revert-fb-changes-2.patch";
-          })
-          ./darwin/bundle_main.patch
-          ./darwin/stub.patch
-        ];
-
-        postPatch = attrs.postPatch + ''
-          substituteInPlace hw/xquartz/mach-startup/stub.c \
-            --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
-        '';
-
-        configureFlags = [
-          # note: --enable-xquartz is auto
-          "CPPFLAGS=-I${./darwin/dri}"
-          "--disable-glamor"
-          "--with-default-font-path="
-          "--with-apple-application-name=XQuartz"
-          "--with-apple-applications-dir=\${out}/Applications"
-          "--with-bundle-id-prefix=org.nixos.xquartz"
-          "--with-sha1=CommonCrypto"
-          "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
-          "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
-          "--with-xkb-output=$out/share/X11/xkb/compiled"
-          "--without-dtrace" # requires Command Line Tools for Xcode
-        ];
-        preConfigure = ''
-          mkdir -p $out/Applications
-          export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-error"
-          substituteInPlace hw/xquartz/pbproxy/Makefile.in --replace -F/System -F${ApplicationServices}
-        '';
-        postInstall = ''
-          rm -fr $out/share/X11/xkb/compiled
-
-          cp -rT ${darwinOtherX}/bin $out/bin
-          rm -f $out/bin/X
-          ln -s Xquartz $out/bin/X
-
-          cp ${darwinOtherX}/share/man -rT $out/share/man
-        '' ;
-        passthru = attrs.passthru // {
-          inherit version;
-        };
-      }));
+      in
+      attrs
+      // (
+        let
+          version = lib.getVersion attrs;
+          commonBuildInputs = attrs.buildInputs ++ [
+            xtrans
+            libxcvt
+          ];
+          commonPropagatedBuildInputs = [
+            dbus
+            libGL
+            libGLU
+            libXext
+            libXfont
+            libXfont2
+            libepoxy
+            libunwind
+            libxshmfence
+            pixman
+            xorgproto
+            zlib
+          ];
+          # XQuartz requires two compilations: the first to get X / XQuartz,
+          # and the second to get Xvfb, Xnest, etc.
+          darwinOtherX = xorgserver.overrideAttrs (oldAttrs: {
+            configureFlags = oldAttrs.configureFlags ++ [
+              "--disable-xquartz"
+              "--enable-xorg"
+              "--enable-xvfb"
+              "--enable-xnest"
+              "--enable-kdrive"
+            ];
+            postInstall = ":"; # prevent infinite recursion
+          });
+
+          fpgit =
+            commit: sha256: name:
+            fetchpatch (
+              {
+                url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/${commit}.diff";
+                inherit sha256;
+              }
+              // lib.optionalAttrs (name != null) { name = name + ".patch"; }
+            );
+        in
+        if (!isDarwin) then
+          {
+            outputs = [
+              "out"
+              "dev"
+            ];
+            patches = [
+              # The build process tries to create the specified logdir when building.
+              #
+              # We set it to /var/log which can't be touched from inside the sandbox causing the build to hard-fail
+              ./dont-create-logdir-during-build.patch
+            ];
+            buildInputs = commonBuildInputs ++ [
+              libdrm
+              mesa
+            ];
+            propagatedBuildInputs =
+              attrs.propagatedBuildInputs or [ ]
+              ++ [ libpciaccess ]
+              ++ commonPropagatedBuildInputs
+              ++ lib.optionals stdenv.isLinux [ udev ];
+            depsBuildBuild = [ buildPackages.stdenv.cc ];
+            prePatch = lib.optionalString stdenv.hostPlatform.isMusl ''
+              export CFLAGS+=" -D__uid_t=uid_t -D__gid_t=gid_t"
+            '';
+            configureFlags = [
+              "--enable-kdrive" # not built by default
+              "--enable-xephyr"
+              "--enable-xcsecurity" # enable SECURITY extension
+              "--with-default-font-path="
+              # there were only paths containing "${prefix}",
+              # and there are no fonts in this package anyway
+              "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
+              "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
+              "--with-xkb-output=$out/share/X11/xkb/compiled"
+              "--with-log-dir=/var/log"
+              "--enable-glamor"
+              "--with-os-name=Nix" # r13y, embeds the build machine's kernel version otherwise
+            ] ++ lib.optionals stdenv.hostPlatform.isMusl [ "--disable-tls" ];
+
+            env.NIX_CFLAGS_COMPILE = toString [
+              # Needed with GCC 12
+              "-Wno-error=array-bounds"
+            ];
+
+            postInstall = ''
+              rm -fr $out/share/X11/xkb/compiled # otherwise X will try to write in it
+              ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others
+                cd "$dev"
+                for f in include/xorg/*.h; do
+                  sed "1i#line 1 \"${attrs.pname}-${attrs.version}/$f\"" -i "$f"
+                done
+              )
+            '';
+            passthru = attrs.passthru // {
+              inherit version; # needed by virtualbox guest additions
+            };
+          }
+        else
+          {
+            nativeBuildInputs = attrs.nativeBuildInputs ++ [
+              autoreconfHook
+              bootstrap_cmds
+              xorg.utilmacros
+              xorg.fontutil
+            ];
+            buildInputs = commonBuildInputs ++ [
+              bootstrap_cmds
+              automake
+              autoconf
+              Xplugin
+              Carbon
+              Cocoa
+            ];
+            propagatedBuildInputs = commonPropagatedBuildInputs ++ [
+              libAppleWM
+              xorgproto
+            ];
+
+            patches = [
+              # XQuartz patchset
+              (fetchpatch {
+                url = "https://github.com/XQuartz/xorg-server/commit/e88fd6d785d5be477d5598e70d105ffb804771aa.patch";
+                sha256 = "1q0a30m1qj6ai924afz490xhack7rg4q3iig2gxsjjh98snikr1k";
+                name = "use-cppflags-not-cflags.patch";
+              })
+              (fetchpatch {
+                url = "https://github.com/XQuartz/xorg-server/commit/75ee9649bcfe937ac08e03e82fd45d9e18110ef4.patch";
+                sha256 = "1vlfylm011y00j8mig9zy6gk9bw2b4ilw2qlsc6la49zi3k0i9fg";
+                name = "use-old-mitrapezoids-and-mitriangles-routines.patch";
+              })
+              (fetchpatch {
+                url = "https://github.com/XQuartz/xorg-server/commit/c58f47415be79a6564a9b1b2a62c2bf866141e73.patch";
+                sha256 = "19sisqzw8x2ml4lfrwfvavc2jfyq2bj5xcf83z89jdxg8g1gdd1i";
+                name = "revert-fb-changes-1.patch";
+              })
+              (fetchpatch {
+                url = "https://github.com/XQuartz/xorg-server/commit/56e6f1f099d2821e5002b9b05b715e7b251c0c97.patch";
+                sha256 = "0zm9g0g1jvy79sgkvy0rjm6ywrdba2xjd1nsnjbxjccckbr6i396";
+                name = "revert-fb-changes-2.patch";
+              })
+              ./darwin/bundle_main.patch
+              ./darwin/stub.patch
+            ];
+
+            postPatch =
+              attrs.postPatch
+              + ''
+                substituteInPlace hw/xquartz/mach-startup/stub.c \
+                  --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
+              '';
+
+            configureFlags = [
+              # note: --enable-xquartz is auto
+              "CPPFLAGS=-I${./darwin/dri}"
+              "--disable-glamor"
+              "--with-default-font-path="
+              "--with-apple-application-name=XQuartz"
+              "--with-apple-applications-dir=\${out}/Applications"
+              "--with-bundle-id-prefix=org.nixos.xquartz"
+              "--with-sha1=CommonCrypto"
+              "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
+              "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
+              "--with-xkb-output=$out/share/X11/xkb/compiled"
+              "--without-dtrace" # requires Command Line Tools for Xcode
+            ];
+            preConfigure = ''
+              mkdir -p $out/Applications
+              export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-error"
+              substituteInPlace hw/xquartz/pbproxy/Makefile.in --replace -F/System -F${ApplicationServices}
+            '';
+            postInstall = ''
+              rm -fr $out/share/X11/xkb/compiled
+
+              cp -rT ${darwinOtherX}/bin $out/bin
+              rm -f $out/bin/X
+              ln -s Xquartz $out/bin/X
+
+              cp ${darwinOtherX}/share/man -rT $out/share/man
+            '';
+            passthru = attrs.passthru // {
+              inherit version;
+            };
+          }
+      )
+    );
 
   lndir = super.lndir.overrideAttrs (attrs: {
-    buildInputs = [];
+    buildInputs = [ ];
     nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
     preConfigure = ''
       export XPROTO_CFLAGS=" "
@@ -918,22 +1285,32 @@ self: super:
         --replace '_X_NORETURN' '__attribute__((noreturn))' \
         --replace 'n_dirs--;' ""
     '';
-    meta = attrs.meta // { mainProgram = "lndir"; };
+    meta = attrs.meta // {
+      mainProgram = "lndir";
+    };
   });
 
   twm = super.twm.overrideAttrs (attrs: {
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [bison flex];
-    meta = attrs.meta // { mainProgram = "twm"; };
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      bison
+      flex
+    ];
+    meta = attrs.meta // {
+      mainProgram = "twm";
+    };
   });
 
   xauth = super.xauth.overrideAttrs (attrs: {
     doCheck = false; # fails
-    preConfigure = attrs.preConfigure or ""
-    # missing transitive dependencies
-    + lib.optionalString stdenv.hostPlatform.isStatic ''
-      export NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -lxcb -lXau -lXdmcp"
-    '';
-    meta = attrs.meta // { mainProgram = "xauth"; };
+    preConfigure =
+      attrs.preConfigure or ""
+      # missing transitive dependencies
+      + lib.optionalString stdenv.hostPlatform.isStatic ''
+        export NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -lxcb -lXau -lXdmcp"
+      '';
+    meta = attrs.meta // {
+      mainProgram = "xauth";
+    };
   });
 
   xbacklight = addMainProgram super.xbacklight { };
@@ -949,31 +1326,38 @@ self: super:
     configureFlags = [ "--with-cursordir=$(out)/share/icons" ];
   });
 
-  xinit = (super.xinit.override {
-    stdenv = if isDarwin then clangStdenv else stdenv;
-  }).overrideAttrs (attrs: {
-    nativeBuildInputs = attrs.nativeBuildInputs ++ lib.optional isDarwin bootstrap_cmds;
-    depsBuildBuild = [ buildPackages.stdenv.cc ];
-    configureFlags = [
-      "--with-xserver=${xorg.xorgserver.out}/bin/X"
-    ] ++ lib.optionals isDarwin [
-      "--with-bundle-id-prefix=org.nixos.xquartz"
-      "--with-launchdaemons-dir=\${out}/LaunchDaemons"
-      "--with-launchagents-dir=\${out}/LaunchAgents"
-    ];
-    postPatch = ''
-      # Avoid replacement of word-looking cpp's builtin macros in Nix's cross-compiled paths
-      substituteInPlace Makefile.in --replace "PROGCPPDEFS =" "PROGCPPDEFS = -Dlinux=linux -Dunix=unix"
-    '';
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xauth ]
-                         ++ lib.optionals isDarwin [ xorg.libX11 xorg.xorgproto ];
-    postFixup = ''
-      substituteInPlace $out/bin/startx \
-        --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc \
-        --replace $out/etc/X11/xinit/xinitrc /etc/X11/xinit/xinitrc
-    '';
-    meta = attrs.meta // { mainProgram = "xinit"; };
-  });
+  xinit =
+    (super.xinit.override { stdenv = if isDarwin then clangStdenv else stdenv; }).overrideAttrs
+      (attrs: {
+        nativeBuildInputs = attrs.nativeBuildInputs ++ lib.optional isDarwin bootstrap_cmds;
+        depsBuildBuild = [ buildPackages.stdenv.cc ];
+        configureFlags =
+          [ "--with-xserver=${xorg.xorgserver.out}/bin/X" ]
+          ++ lib.optionals isDarwin [
+            "--with-bundle-id-prefix=org.nixos.xquartz"
+            "--with-launchdaemons-dir=\${out}/LaunchDaemons"
+            "--with-launchagents-dir=\${out}/LaunchAgents"
+          ];
+        postPatch = ''
+          # Avoid replacement of word-looking cpp's builtin macros in Nix's cross-compiled paths
+          substituteInPlace Makefile.in --replace "PROGCPPDEFS =" "PROGCPPDEFS = -Dlinux=linux -Dunix=unix"
+        '';
+        propagatedBuildInputs =
+          attrs.propagatedBuildInputs or [ ]
+          ++ [ xorg.xauth ]
+          ++ lib.optionals isDarwin [
+            xorg.libX11
+            xorg.xorgproto
+          ];
+        postFixup = ''
+          substituteInPlace $out/bin/startx \
+            --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc \
+            --replace $out/etc/X11/xinit/xinitrc /etc/X11/xinit/xinitrc
+        '';
+        meta = attrs.meta // {
+          mainProgram = "xinit";
+        };
+      });
 
   xf86videointel = super.xf86videointel.overrideAttrs (attrs: {
     # the update script only works with released tarballs :-/
@@ -986,13 +1370,24 @@ self: super:
       rev = "31486f40f8e8f8923ca0799aea84b58799754564";
       sha256 = "sha256-nqT9VZDb2kAC72ot9UCdwEkM1uuP9NriJePulzrdZlM=";
     };
-    buildInputs = attrs.buildInputs ++ [ xorg.libXScrnSaver xorg.libXv xorg.pixman xorg.utilmacros ];
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [autoreconfHook ];
-    configureFlags = [ "--with-default-dri=3" "--enable-tools" ];
+    buildInputs = attrs.buildInputs ++ [
+      xorg.libXScrnSaver
+      xorg.libXv
+      xorg.pixman
+      xorg.utilmacros
+    ];
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook ];
+    configureFlags = [
+      "--with-default-dri=3"
+      "--enable-tools"
+    ];
     patches = [ ./use_crocus_and_iris.patch ];
 
     meta = attrs.meta // {
-      platforms = ["i686-linux" "x86_64-linux"];
+      platforms = [
+        "i686-linux"
+        "x86_64-linux"
+      ];
     };
   });
 
@@ -1065,12 +1460,16 @@ self: super:
 
   xrdb = super.xrdb.overrideAttrs (attrs: {
     configureFlags = [ "--with-cpp=${mcpp}/bin/mcpp" ];
-    meta = attrs.meta // { mainProgram = "xrdb"; };
+    meta = attrs.meta // {
+      mainProgram = "xrdb";
+    };
   });
 
   sessreg = super.sessreg.overrideAttrs (attrs: {
     preBuild = "sed -i 's|gcc -E|gcc -E -P|' man/Makefile";
-    meta = attrs.meta // { mainProgram = "sessreg"; };
+    meta = attrs.meta // {
+      mainProgram = "sessreg";
+    };
   });
 
   xrandr = super.xrandr.overrideAttrs (attrs: {
@@ -1110,7 +1509,6 @@ self: super:
       mkfontscale "$fontDir"
     '';
   });
-
 }
 
 # mark some packages as unfree
@@ -1142,14 +1540,15 @@ self: super:
       "fontjismisc"
     ];
 
-    setLicense = license: name:
+    setLicense =
+      license: name:
       super.${name}.overrideAttrs (attrs: {
-        meta = attrs.meta // { inherit license; };
+        meta = attrs.meta // {
+          inherit license;
+        };
       });
-    mapNamesToAttrs = f: names: with lib;
-      listToAttrs (zipListsWith nameValuePair names (map f names));
-
+    mapNamesToAttrs = f: names: with lib; listToAttrs (zipListsWith nameValuePair names (map f names));
   in
-    mapNamesToAttrs (setLicense lib.licenses.unfreeRedistributable) redist //
-    mapNamesToAttrs (setLicense lib.licenses.unfree) unfree
+  mapNamesToAttrs (setLicense lib.licenses.unfreeRedistributable) redist
+  // mapNamesToAttrs (setLicense lib.licenses.unfree) unfree
 )
