From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg/overrides.nix: format & rename self super to final prev
Date: Sat, 26 Oct 2024 14:33:17 +0000
Message-ID: <351453.patch.3056abcc0488@nixpkgs.nixlore.dev>
In-Reply-To: <351453@nixpkgs.nixlore.dev>
References: <351453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351453/commits/3056abcc04884ed067376f9b10a100b78e84ef8e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 1646 +++++++++++++++++----------
 1 file changed, 1043 insertions(+), 603 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index ebf68e2680f5..31f7e8135df1 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1,111 +1,203 @@
-{ callPackage,
-  lib, stdenv, makeWrapper, fetchurl, fetchpatch, fetchFromGitLab, buildPackages,
-  automake, autoconf, libiconv, libtool, intltool, gettext, gzip, python3, perl,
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
+  gzip,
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
   inherit (stdenv.hostPlatform) isDarwin;
 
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
-self: super:
+final: prev:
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
 
-  appres = super.appres.overrideAttrs (attrs: {
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [ meson ninja ];
-    meta = attrs.meta // { mainProgram = "appres"; };
+  appres = prev.appres.overrideAttrs (attrs: {
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      meson
+      ninja
+    ];
+    meta = attrs.meta // {
+      mainProgram = "appres";
+    };
   });
 
-  bdftopcf = super.bdftopcf.overrideAttrs (attrs: {
+  bdftopcf = prev.bdftopcf.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
-    meta = attrs.meta // { mainProgram = "bdftopcf"; };
+    meta = attrs.meta // {
+      mainProgram = "bdftopcf";
+    };
   });
 
-  bitmap = addMainProgram super.bitmap { };
+  bitmap = addMainProgram prev.bitmap { };
 
-  editres = super.editres.overrideAttrs (attrs: {
+  editres = prev.editres.overrideAttrs (attrs: {
     hardeningDisable = [ "format" ];
-    meta = attrs.meta // { mainProgram = "editres"; };
+    meta = attrs.meta // {
+      mainProgram = "editres";
+    };
   });
 
-  fontmiscmisc = super.fontmiscmisc.overrideAttrs (attrs: {
-    postInstall =
-      ''
-        ALIASFILE=${xorg.fontalias}/share/fonts/X11/misc/fonts.alias
-        test -f $ALIASFILE
-        cp $ALIASFILE $out/lib/X11/fonts/misc/fonts.alias
-      '';
+  fontmiscmisc = prev.fontmiscmisc.overrideAttrs (attrs: {
+    postInstall = ''
+      ALIASFILE=${xorg.fontalias}/share/fonts/X11/misc/fonts.alias
+      test -f $ALIASFILE
+      cp $ALIASFILE $out/lib/X11/fonts/misc/fonts.alias
+    '';
   });
 
-  fonttosfnt = super.fonttosfnt.overrideAttrs (attrs: {
+  fonttosfnt = prev.fonttosfnt.overrideAttrs (attrs: {
     meta = attrs.meta // {
       license = lib.licenses.mit;
       mainProgram = "fonttosfnt";
     };
   });
 
-  gccmakedep = addMainProgram super.gccmakedep { };
-  iceauth = addMainProgram super.iceauth { };
-  ico = addMainProgram super.ico { };
+  gccmakedep = addMainProgram prev.gccmakedep { };
+  iceauth = addMainProgram prev.iceauth { };
+  ico = addMainProgram prev.ico { };
 
-  imake = super.imake.overrideAttrs (attrs: {
+  imake = prev.imake.overrideAttrs (attrs: {
     inherit (xorg) xorgcffiles;
     x11BuildHook = ./imake.sh;
-    patches = [./imake.patch ./imake-cc-wrapper-uberhack.patch];
+    patches = [
+      ./imake.patch
+      ./imake-cc-wrapper-uberhack.patch
+    ];
     setupHook = ./imake-setup-hook.sh;
-    CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${if stdenv.hostPlatform.isDarwin
-      then "${tradcpp}/bin/cpp"
-      else "gcc"}\"'";
+    CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${
+      if stdenv.hostPlatform.isDarwin then "${tradcpp}/bin/cpp" else "gcc"
+    }\"'";
 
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
 
-  libxcb = super.libxcb.overrideAttrs (attrs: {
+  libxcb = prev.libxcb.overrideAttrs (attrs: {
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
@@ -137,26 +229,39 @@ self: super:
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
-
-  libX11 = super.libX11.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "man" ];
-    configureFlags = attrs.configureFlags or []
+  libxcvt = prev.libxcvt.overrideAttrs (
+    {
+      meta ? { },
+      ...
+    }:
+    {
+      meta = meta // {
+        homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcvt";
+        mainProgram = "cvt";
+        badPlatforms = meta.badPlatforms or [ ] ++ [
+          lib.systems.inspect.platformPatterns.isStatic
+        ];
+      };
+    }
+  );
+
+  libX11 = prev.libX11.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "man"
+    ];
+    configureFlags =
+      attrs.configureFlags or [ ]
       ++ malloc0ReturnsNullCrossFlag
       ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "ac_cv_path_RAWCPP=cpp";
-    depsBuildBuild = [
-      buildPackages.stdenv.cc
-    ] ++ lib.optionals stdenv.hostPlatform.isStatic [
-      (xorg.buildPackages.stdenv.cc.libc.static or null)
-    ];
+    depsBuildBuild =
+      [
+        buildPackages.stdenv.cc
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isStatic [
+        (xorg.buildPackages.stdenv.cc.libc.static or null)
+      ];
     preConfigure = ''
       sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
     '';
@@ -165,145 +270,191 @@ self: super:
       rm -rf $out/share/doc
     '';
     CPP = lib.optionalString stdenv.hostPlatform.isDarwin "clang -E -";
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
-  libAppleWM = super.libAppleWM.overrideAttrs (attrs: {
+  libAppleWM = prev.libAppleWM.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ ApplicationServices ];
     preConfigure = ''
       substituteInPlace src/Makefile.in --replace -F/System -F${ApplicationServices}
     '';
   });
 
-  libXau = super.libXau.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
+  libXau = prev.libXau.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
-  libXdmcp = super.libXdmcp.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
+  libXdmcp = prev.libXdmcp.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
     meta = attrs.meta // {
       pkgConfigModules = [ "xdmcp" ];
     };
   });
 
-  libXtst = super.libXtst.overrideAttrs (attrs: {
+  libXtst = prev.libXtst.overrideAttrs (attrs: {
     meta = attrs.meta // {
       pkgConfigModules = [ "xtst" ];
     };
   });
 
-  libXfont = super.libXfont.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ freetype ]; # propagate link reqs. like bzip2
+  libXfont = prev.libXfont.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ freetype ]; # propagate link reqs. like bzip2
     # prevents "misaligned_stack_error_entering_dyld_stub_binder"
     configureFlags = lib.optional isDarwin "CFLAGS=-O0";
   });
 
-  libXxf86vm = super.libXxf86vm.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXxf86vm = prev.libXxf86vm.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libXxf86dga = super.libXxf86dga.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXxf86dga = prev.libXxf86dga.overrideAttrs (attrs: {
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libXxf86misc = super.libXxf86misc.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXxf86misc = prev.libXxf86misc.overrideAttrs (attrs: {
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libdmx = super.libdmx.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libdmx = prev.libdmx.overrideAttrs (attrs: {
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libFS = super.libFS.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libFS = prev.libFS.overrideAttrs (attrs: {
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libWindowsWM = super.libWindowsWM.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libWindowsWM = prev.libWindowsWM.overrideAttrs (attrs: {
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  listres = addMainProgram super.listres { };
+  listres = addMainProgram prev.listres { };
 
-  xdpyinfo = super.xdpyinfo.overrideAttrs (attrs: {
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    preConfigure = attrs.preConfigure or ""
-    # missing transitive dependencies
-    + lib.optionalString stdenv.hostPlatform.isStatic ''
-      export NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -lXau -lXdmcp"
-    '';
+  xdpyinfo = prev.xdpyinfo.overrideAttrs (attrs: {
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
   });
 
-  xdm = super.xdm.overrideAttrs (attrs: {
+  xdm = prev.xdm.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ libxcrypt ];
-    configureFlags = attrs.configureFlags or [] ++ [
-      "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
-    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
-      # checking for /dev/urandom... configure: error: cannot check for file existence when cross compiling
-      [ "ac_cv_file__dev_urandom=true" "ac_cv_file__dev_random=true" ];
-    meta = attrs.meta // { mainProgram = "xdm"; };
+    configureFlags =
+      attrs.configureFlags or [ ]
+      ++ [
+        "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
+      ]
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
   # Note: most of these are in Requires.private, so maybe builder.sh
   # should propagate them automatically.
-  libXt = super.libXt.overrideAttrs (attrs: {
+  libXt = prev.libXt.overrideAttrs (attrs: {
     preConfigure = ''
       sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
     '';
-    configureFlags = attrs.configureFlags or []
+    configureFlags =
+      attrs.configureFlags or [ ]
       ++ malloc0ReturnsNullCrossFlag
       ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "ac_cv_path_RAWCPP=cpp";
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libSM ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libSM ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     CPP = if stdenv.hostPlatform.isDarwin then "clang -E -" else "${stdenv.cc.targetPrefix}cc -E -";
     outputDoc = "devdoc";
-    outputs = [ "out" "dev" "devdoc" ];
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
   });
 
-  luit = super.luit.overrideAttrs (attrs: {
+  luit = prev.luit.overrideAttrs (attrs: {
     # See https://bugs.freedesktop.org/show_bug.cgi?id=47792
     # Once the bug is fixed upstream, this can be removed.
     configureFlags = [ "--disable-selective-werror" ];
 
-    buildInputs = attrs.buildInputs ++ [libiconv];
-    meta = attrs.meta // { mainProgram = "luit"; };
+    buildInputs = attrs.buildInputs ++ [ libiconv ];
+    meta = attrs.meta // {
+      mainProgram = "luit";
+    };
   });
 
-  libICE = super.libICE.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
+  libICE = prev.libICE.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
   });
 
-  libXcomposite = super.libXcomposite.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes ];
+  libXcomposite = prev.libXcomposite.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXfixes ];
   });
 
-  libXaw = super.libXaw.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "devdoc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXmu ];
+  libXaw = prev.libXaw.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXmu ];
   });
 
-  libXcursor = super.libXcursor.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+  libXcursor = prev.libXcursor.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
-  libXdamage = super.libXdamage.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+  libXdamage = prev.libXdamage.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
-  libXft = super.libXft.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXrender freetype fontconfig ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXft = prev.libXft.overrideAttrs (attrs: {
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
@@ -314,112 +465,182 @@ self: super:
     };
   });
 
-  libXext = super.libXext.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "man" "doc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto xorg.libXau ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXext = prev.libXext.overrideAttrs (attrs: {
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
 
-  libXfixes = super.libXfixes.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+  libXfixes = prev.libXfixes.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
-  libXi = super.libXi.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "man" "doc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes xorg.libXext ];
-    configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      "xorg_cv_malloc0_returns_null=no"
-    ] ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
+  libXi = prev.libXi.overrideAttrs (attrs: {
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
+      lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+        "xorg_cv_malloc0_returns_null=no"
+      ]
+      ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
   });
 
-  libXinerama = super.libXinerama.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXinerama = prev.libXinerama.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXmu = super.libXmu.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
+  libXmu = prev.libXmu.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
     buildFlags = [ "BITMAP_DEFINES='-DBITMAPDIR=\"/no-such-path\"'" ];
   });
 
-  libXrandr = super.libXrandr.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXrender ];
+  libXrandr = prev.libXrandr.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXrender ];
   });
 
-  libSM = super.libSM.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libICE ];
+  libSM = prev.libSM.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libICE ];
   });
 
-  libXrender = super.libXrender.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
+  libXrender = prev.libXrender.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
-  libXres = super.libXres.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "devdoc" ];
+  libXres = prev.libXres.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
     buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXScrnSaver = super.libXScrnSaver.overrideAttrs (attrs: {
+  libXScrnSaver = prev.libXScrnSaver.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXv = super.libXv.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "devdoc" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
+  libXv = prev.libXv.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXvMC = super.libXvMC.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" "doc" ];
-    configureFlags = attrs.configureFlags or []
-      ++ malloc0ReturnsNullCrossFlag;
-    buildInputs = attrs.buildInputs ++ [xorg.xorgproto];
+  libXvMC = prev.libXvMC.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
+    buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
   });
 
-  libXp = super.libXp.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+  libXp = prev.libXp.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
-  libXpm = super.libXpm.overrideAttrs (attrs: {
-    outputs = [ "bin" "dev" "out" ]; # tiny man in $bin
+  libXpm = prev.libXpm.overrideAttrs (attrs: {
+    outputs = [
+      "bin"
+      "dev"
+      "out"
+    ]; # tiny man in $bin
     patchPhase = "sed -i '/USE_GETTEXT_TRUE/d' sxpm/Makefile.in cxpm/Makefile.in";
     XPM_PATH_COMPRESS = lib.makeBinPath [ ncompress ];
     XPM_PATH_GZIP = lib.makeBinPath [ gzip ];
     XPM_PATH_UNCOMPRESS = lib.makeBinPath [ gzip ];
-    meta = attrs.meta // { mainProgram = "sxpm"; };
+    meta = attrs.meta // {
+      mainProgram = "sxpm";
+    };
   });
 
-  libXpresent = super.libXpresent.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [ xorg.libXext xorg.libXfixes xorg.libXrandr ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes ];
+  libXpresent = prev.libXpresent.overrideAttrs (attrs: {
+    buildInputs = attrs.buildInputs ++ [
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXrandr
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXfixes ];
   });
 
-  libxkbfile = super.libxkbfile.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to avoid propagation
+  libxkbfile = prev.libxkbfile.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to avoid propagation
   });
 
-  libxshmfence = super.libxshmfence.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to avoid propagation
+  libxshmfence = prev.libxshmfence.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to avoid propagation
   });
 
-  libpciaccess = super.libpciaccess.overrideAttrs (attrs: {
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [ meson ninja ];
+  libpciaccess = prev.libpciaccess.overrideAttrs (attrs: {
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      meson
+      ninja
+    ];
 
-    buildInputs = attrs.buildInputs ++ [ zlib ]
-      ++ lib.optionals stdenv.hostPlatform.isNetBSD [ netbsd.libarch netbsd.libpci ];
+    buildInputs =
+      attrs.buildInputs
+      ++ [ zlib ]
+      ++ lib.optionals stdenv.hostPlatform.isNetBSD [
+        netbsd.libarch
+        netbsd.libpci
+      ];
 
     mesonFlags = [
       (lib.mesonOption "pci-ids" "${hwdata}/share/hwdata")
@@ -428,8 +649,14 @@ self: super:
 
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
@@ -437,78 +664,117 @@ self: super:
     };
   });
 
-  libpthreadstubs = super.libpthreadstubs.overrideAttrs (attrs: {
+  libpthreadstubs = prev.libpthreadstubs.overrideAttrs (attrs: {
     # only contains a pkgconfig file on linux and windows
-    meta = attrs.meta // { platforms = lib.platforms.unix ++ lib.platforms.windows; };
+    meta = attrs.meta // {
+      platforms = lib.platforms.unix ++ lib.platforms.windows;
+    };
   });
 
-  setxkbmap = super.setxkbmap.overrideAttrs (attrs: {
-    postInstall =
-      ''
-        mkdir -p $out/share/man/man7
-        ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
-        ln -sfn ${xorg.xkeyboardconfig}/share/man/man7/xkeyboard-config.7.gz $out/share/man/man7
-      '';
-    meta = attrs.meta // { mainProgram = "setxkbmap"; };
+  setxkbmap = prev.setxkbmap.overrideAttrs (attrs: {
+    postInstall = ''
+      mkdir -p $out/share/man/man7
+      ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
+      ln -sfn ${xorg.xkeyboardconfig}/share/man/man7/xkeyboard-config.7.gz $out/share/man/man7
+    '';
+    meta = attrs.meta // {
+      mainProgram = "setxkbmap";
+    };
   });
 
-  makedepend = addMainProgram super.makedepend { };
-  mkfontscale = addMainProgram super.mkfontscale { };
-  oclock = addMainProgram super.oclock { };
-  smproxy = addMainProgram super.smproxy { };
-  transset = addMainProgram super.transset { };
+  makedepend = addMainProgram prev.makedepend { };
+  mkfontscale = addMainProgram prev.mkfontscale { };
+  oclock = addMainProgram prev.oclock { };
+  smproxy = addMainProgram prev.smproxy { };
+  transset = addMainProgram prev.transset { };
 
-  utilmacros = super.utilmacros.overrideAttrs (attrs: { # not needed for releases, we propagate the needed tools
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ automake autoconf libtool ];
+  utilmacros = prev.utilmacros.overrideAttrs (attrs: {
+    # not needed for releases, we propagate the needed tools
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
+      automake
+      autoconf
+      libtool
+    ];
   });
 
-  viewres = addMainProgram super.viewres { };
+  viewres = addMainProgram prev.viewres { };
 
-  x11perf = super.x11perf.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [ freetype fontconfig ];
-    meta = attrs.meta // { mainProgram = "x11perf"; };
+  x11perf = prev.x11perf.overrideAttrs (attrs: {
+    buildInputs = attrs.buildInputs ++ [
+      freetype
+      fontconfig
+    ];
+    meta = attrs.meta // {
+      mainProgram = "x11perf";
+    };
   });
 
-  xcalc = addMainProgram super.xcalc { };
+  xcalc = addMainProgram prev.xcalc { };
 
-  xcbutil = super.xcbutil.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+  xcbutil = prev.xcbutil.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
   });
 
-  xcbutilerrors = super.xcbutilerrors.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+  xcbutilerrors = prev.xcbutilerrors.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
-  xcbutilcursor = super.xcbutilcursor.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
-    meta = attrs.meta // { maintainers = [ lib.maintainers.lovek323 ]; };
+  xcbutilcursor = prev.xcbutilcursor.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    meta = attrs.meta // {
+      maintainers = [ lib.maintainers.lovek323 ];
+    };
   });
 
-  xcbutilimage = super.xcbutilimage.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+  xcbutilimage = prev.xcbutilimage.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
-  xcbutilkeysyms = super.xcbutilkeysyms.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+  xcbutilkeysyms = prev.xcbutilkeysyms.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
-  xcbutilrenderutil = super.xcbutilrenderutil.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+  xcbutilrenderutil = prev.xcbutilrenderutil.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
-  xcbutilwm = super.xcbutilwm.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
+  xcbutilwm = prev.xcbutilwm.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to get rid of propagating others
   });
 
-  xf86inputevdev = super.xf86inputevdev.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # to get rid of xorgserver.dev; man is tiny
+  xf86inputevdev = prev.xf86inputevdev.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # to get rid of xorgserver.dev; man is tiny
     preBuild = "sed -e '/motion_history_proc/d; /history_size/d;' -i src/*.c";
     configureFlags = [
       "--with-sdkdir=${placeholder "dev"}/include/xorg"
     ];
   });
 
-  xf86inputmouse = super.xf86inputmouse.overrideAttrs (attrs: {
+  xf86inputmouse = prev.xf86inputmouse.overrideAttrs (attrs: {
     configureFlags = [
       "--with-sdkdir=${placeholder "out"}/include/xorg"
     ];
@@ -517,7 +783,7 @@ self: super:
     };
   });
 
-  xf86inputjoystick = super.xf86inputjoystick.overrideAttrs (attrs: {
+  xf86inputjoystick = prev.xf86inputjoystick.overrideAttrs (attrs: {
     configureFlags = [
       "--with-sdkdir=${placeholder "out"}/include/xorg"
     ];
@@ -526,28 +792,34 @@ self: super:
     };
   });
 
-  xf86inputkeyboard = super.xf86inputkeyboard.overrideAttrs (attrs: {
+  xf86inputkeyboard = prev.xf86inputkeyboard.overrideAttrs (attrs: {
     meta = attrs.meta // {
       platforms = lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
     };
   });
 
-  xf86inputlibinput = super.xf86inputlibinput.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+  xf86inputlibinput = prev.xf86inputlibinput.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
     configureFlags = [
       "--with-sdkdir=${placeholder "dev"}/include/xorg"
     ];
   });
 
-  xf86inputsynaptics = super.xf86inputsynaptics.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ]; # *.pc pulls xorgserver.dev
+  xf86inputsynaptics = prev.xf86inputsynaptics.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # *.pc pulls xorgserver.dev
     configureFlags = [
       "--with-sdkdir=${placeholder "dev"}/include/xorg"
       "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
     ];
   });
 
-  xf86inputvmmouse = super.xf86inputvmmouse.overrideAttrs (attrs: {
+  xf86inputvmmouse = prev.xf86inputvmmouse.overrideAttrs (attrs: {
     configureFlags = [
       "--sysconfdir=${placeholder "out"}/etc"
       "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
@@ -555,94 +827,161 @@ self: super:
     ];
 
     meta = attrs.meta // {
-      platforms = ["i686-linux" "x86_64-linux"];
+      platforms = [
+        "i686-linux"
+        "x86_64-linux"
+      ];
     };
   });
 
-  xf86inputvoid = brokenOnDarwin super.xf86inputvoid; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputvoid.x86_64-darwin
-  xf86videodummy = brokenOnDarwin super.xf86videodummy; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videodummy.x86_64-darwin
+  xf86inputvoid = brokenOnDarwin prev.xf86inputvoid; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputvoid.x86_64-darwin
+  xf86videodummy = brokenOnDarwin prev.xf86videodummy; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videodummy.x86_64-darwin
 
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
+  xf86videoark = prev.xf86videoark.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videogeode = prev.xf86videogeode.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videoglide = prev.xf86videoglide.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videoi128 = prev.xf86videoi128.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videonewport = prev.xf86videonewport.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videos3virge = prev.xf86videos3virge.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videotga = prev.xf86videotga.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videov4l = prev.xf86videov4l.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videovoodoo = prev.xf86videovoodoo.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+  xf86videowsfb = prev.xf86videowsfb.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = true;
+    };
+  });
+
+  xf86videoomap = prev.xf86videoomap.overrideAttrs (attrs: {
     env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=format-overflow" ];
   });
 
-  xf86videoamdgpu = super.xf86videoamdgpu.overrideAttrs (attrs: {
+  xf86videoamdgpu = prev.xf86videoamdgpu.overrideAttrs (attrs: {
     configureFlags = [ "--with-xorg-conf-dir=$(out)/share/X11/xorg.conf.d" ];
   });
 
-  xf86videonouveau = super.xf86videonouveau.overrideAttrs (attrs: {
+  xf86videonouveau = prev.xf86videonouveau.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook ];
-    buildInputs =  attrs.buildInputs ++ [ xorg.utilmacros ];
+    buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
   });
 
-  xf86videoglint = super.xf86videoglint.overrideAttrs (attrs: {
+  xf86videoglint = prev.xf86videoglint.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook ];
-    buildInputs =  attrs.buildInputs ++ [ xorg.utilmacros ];
+    buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
     # https://gitlab.freedesktop.org/xorg/driver/xf86-video-glint/-/issues/1
-    meta = attrs.meta // { broken = true; };
+    meta = attrs.meta // {
+      broken = true;
+    };
   });
 
-  xf86videosuncg6 = super.xf86videosuncg6.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosuncg6.x86_64-darwin
+  xf86videosuncg6 = prev.xf86videosuncg6.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = isDarwin;
+    }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosuncg6.x86_64-darwin
   });
 
-  xf86videosunffb = super.xf86videosunffb.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunffb.x86_64-darwin
+  xf86videosunffb = prev.xf86videosunffb.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = isDarwin;
+    }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunffb.x86_64-darwin
   });
 
-  xf86videosunleo = super.xf86videosunleo.overrideAttrs (attrs: {
-    meta = attrs.meta // { broken = isDarwin; }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunleo.x86_64-darwin
+  xf86videosunleo = prev.xf86videosunleo.overrideAttrs (attrs: {
+    meta = attrs.meta // {
+      broken = isDarwin;
+    }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunleo.x86_64-darwin
   });
 
-  xf86videovmware = super.xf86videovmware.overrideAttrs (attrs: {
-    buildInputs =  attrs.buildInputs ++ [ mesa mesa.driversdev llvm ]; # for libxatracker
+  xf86videovmware = prev.xf86videovmware.overrideAttrs (attrs: {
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
 
-  xf86videoqxl = super.xf86videoqxl.overrideAttrs (attrs: {
-    buildInputs =  attrs.buildInputs ++ [ spice-protocol ];
+  xf86videoqxl = prev.xf86videoqxl.overrideAttrs (attrs: {
+    buildInputs = attrs.buildInputs ++ [ spice-protocol ];
   });
 
-  xf86videosiliconmotion = super.xf86videosiliconmotion.overrideAttrs (attrs: {
+  xf86videosiliconmotion = prev.xf86videosiliconmotion.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      platforms = ["i686-linux" "x86_64-linux"];
+      platforms = [
+        "i686-linux"
+        "x86_64-linux"
+      ];
     };
   });
 
-  xdriinfo = super.xdriinfo.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [libGL];
-    meta = attrs.meta // { mainProgram = "xdriinfo"; };
+  xdriinfo = prev.xdriinfo.overrideAttrs (attrs: {
+    buildInputs = attrs.buildInputs ++ [ libGL ];
+    meta = attrs.meta // {
+      mainProgram = "xdriinfo";
+    };
   });
 
-  xev = addMainProgram super.xev { };
-  xeyes = addMainProgram super.xeyes { };
+  xev = addMainProgram prev.xev { };
+  xeyes = addMainProgram prev.xeyes { };
 
-  xvinfo = super.xvinfo.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [xorg.libXext];
-    meta = attrs.meta // { mainProgram = "xvinfo"; };
+  xvinfo = prev.xvinfo.overrideAttrs (attrs: {
+    buildInputs = attrs.buildInputs ++ [ xorg.libXext ];
+    meta = attrs.meta // {
+      mainProgram = "xvinfo";
+    };
   });
 
-  xkbcomp = super.xkbcomp.overrideAttrs (attrs: {
+  xkbcomp = prev.xkbcomp.overrideAttrs (attrs: {
     configureFlags = [ "--with-xkb-config-root=${xorg.xkeyboardconfig}/share/X11/xkb" ];
-    meta = attrs.meta // { mainProgram = "xkbcomp"; };
+    meta = attrs.meta // {
+      mainProgram = "xkbcomp";
+    };
   });
 
-  xkeyboardconfig = super.xkeyboardconfig.overrideAttrs (attrs: {
+  xkeyboardconfig = prev.xkeyboardconfig.overrideAttrs (attrs: {
     prePatch = ''
       patchShebangs rules/merge.py rules/compat/map-variants.py rules/generate-options-symbols.py rules/xml2lst.pl
     '';
@@ -667,16 +1006,18 @@ self: super:
 
   # xkeyboardconfig variant extensible with custom layouts.
   # See nixos/modules/services/x11/extra-layouts.nix
-  xkeyboardconfig_custom = { layouts ? { } }:
-  let
-    patchIn = name: layout:
-    ''
+  xkeyboardconfig_custom =
+    {
+      layouts ? { },
+    }:
+    let
+      patchIn = name: layout: ''
         # install layout files
-        ${lib.optionalString (layout.compatFile   != null) "cp '${layout.compatFile}'   'compat/${name}'"}
+        ${lib.optionalString (layout.compatFile != null) "cp '${layout.compatFile}'   'compat/${name}'"}
         ${lib.optionalString (layout.geometryFile != null) "cp '${layout.geometryFile}' 'geometry/${name}'"}
         ${lib.optionalString (layout.keycodesFile != null) "cp '${layout.keycodesFile}' 'keycodes/${name}'"}
-        ${lib.optionalString (layout.symbolsFile  != null) "cp '${layout.symbolsFile}'  'symbols/${name}'"}
-        ${lib.optionalString (layout.typesFile    != null) "cp '${layout.typesFile}'    'types/${name}'"}
+        ${lib.optionalString (layout.symbolsFile != null) "cp '${layout.symbolsFile}'  'symbols/${name}'"}
+        ${lib.optionalString (layout.typesFile != null) "cp '${layout.typesFile}'    'types/${name}'"}
 
         # add model description
         ${ed}/bin/ed -v rules/base.xml <<EOF
@@ -713,24 +1054,27 @@ self: super:
         .
         w
         EOF
-    '';
-  in
+      '';
+    in
     xorg.xkeyboardconfig.overrideAttrs (old: {
       buildInputs = old.buildInputs ++ [ automake ];
-      postPatch   = lib.concatStrings (lib.mapAttrsToList patchIn layouts);
+      postPatch = lib.concatStrings (lib.mapAttrsToList patchIn layouts);
     });
 
-  xlsfonts = super.xlsfonts.overrideAttrs (attrs: {
+  xlsfonts = prev.xlsfonts.overrideAttrs (attrs: {
     meta = attrs.meta // {
       license = lib.licenses.mit;
       mainProgram = "xlsfonts";
     };
   });
 
-  xorgproto = super.xorgproto.overrideAttrs (attrs: {
-    buildInputs = [];
-    propagatedBuildInputs = [];
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [ meson ninja ];
+  xorgproto = prev.xorgproto.overrideAttrs (attrs: {
+    buildInputs = [ ];
+    propagatedBuildInputs = [ ];
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      meson
+      ninja
+    ];
     # adds support for printproto needed for libXp
     mesonFlags = [ "-Dlegacy=true" ];
 
@@ -740,208 +1084,264 @@ self: super:
         sha256 = "sha256-Izzz9In53W7CC++k1bLr78iSrmxpFm1cH8qcSpptoUQ=";
       })
     ];
-    meta = attrs.meta // { platforms = lib.platforms.unix ++ lib.platforms.windows; };
+    meta = attrs.meta // {
+      platforms = lib.platforms.unix ++ lib.platforms.windows;
+    };
   });
 
-  xorgserver = super.xorgserver.overrideAttrs (attrs_passed:
+  xorgserver = prev.xorgserver.overrideAttrs (
+    attrs_passed:
     let
       attrs = attrs_passed // {
-        buildInputs = attrs_passed.buildInputs ++
-          lib.optional (libdrm != null) libdrm.dev;
+        buildInputs = attrs_passed.buildInputs ++ lib.optional (libdrm != null) libdrm.dev;
         postPatch = ''
           for i in dri3/*.c
           do
             sed -i -e "s|#include <drm_fourcc.h>|#include <libdrm/drm_fourcc.h>|" $i
           done
         '';
-        meta = attrs_passed.meta // { mainProgram = "X"; };
+        meta = attrs_passed.meta // {
+          mainProgram = "X";
+        };
       };
-    in attrs //
-    (let
-      version = lib.getVersion attrs;
-      commonBuildInputs = attrs.buildInputs ++ [ xorg.xtrans xorg.libxcvt ];
-      commonPropagatedBuildInputs = [
-        dbus libGL libGLU xorg.libXext xorg.libXfont xorg.libXfont2 libepoxy libunwind
-        xorg.libxshmfence xorg.pixman xorg.xorgproto zlib
-      ];
-      # XQuartz requires two compilations: the first to get X / XQuartz,
-      # and the second to get Xvfb, Xnest, etc.
-      darwinOtherX = xorg.xorgserver.overrideAttrs (oldAttrs: {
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
     in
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
-        propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libpciaccess ] ++ commonPropagatedBuildInputs ++ lib.optionals stdenv.hostPlatform.isLinux [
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
+    attrs
+    // (
+      let
+        version = lib.getVersion attrs;
+        commonBuildInputs = attrs.buildInputs ++ [
+          xorg.xtrans
+          xorg.libxcvt
         ];
-
-        postInstall = ''
-          rm -fr $out/share/X11/xkb/compiled # otherwise X will try to write in it
-          ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others
-            cd "$dev"
-            for f in include/xorg/*.h; do
-              sed "1i#line 1 \"${attrs.pname}-${attrs.version}/$f\"" -i "$f"
-            done
-          )
-        '';
-        passthru = attrs.passthru // {
-          inherit version; # needed by virtualbox guest additions
-        };
-      } else {
-        nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook bootstrap_cmds xorg.utilmacros xorg.fontutil ];
-        buildInputs = commonBuildInputs ++ [
-          bootstrap_cmds automake autoconf
-          Xplugin Carbon Cocoa
-          mesa
-        ];
-        propagatedBuildInputs = commonPropagatedBuildInputs ++ [
-          xorg.libAppleWM xorg.xorgproto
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
+        commonPropagatedBuildInputs = [
+          dbus
+          libGL
+          libGLU
+          xorg.libXext
+          xorg.libXfont
+          xorg.libXfont2
+          libepoxy
+          libunwind
+          xorg.libxshmfence
+          xorg.pixman
+          xorg.xorgproto
+          zlib
         ];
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
+        # XQuartz requires two compilations: the first to get X / XQuartz,
+        # and the second to get Xvfb, Xnest, etc.
+        darwinOtherX = xorg.xorgserver.overrideAttrs (oldAttrs: {
+          configureFlags = oldAttrs.configureFlags ++ [
+            "--disable-xquartz"
+            "--enable-xorg"
+            "--enable-xvfb"
+            "--enable-xnest"
+            "--enable-kdrive"
+          ];
+          postInstall = ":"; # prevent infinite recursion
+        });
+
+        fpgit =
+          commit: sha256: name:
+          fetchpatch (
+            {
+              url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/${commit}.diff";
+              inherit sha256;
+            }
+            // lib.optionalAttrs (name != null) {
+              name = name + ".patch";
+            }
+          );
+      in
+      if (!isDarwin) then
+        {
+          outputs = [
+            "out"
+            "dev"
+          ];
+          patches = [
+            # The build process tries to create the specified logdir when building.
+            #
+            # We set it to /var/log which can't be touched from inside the sandbox causing the build to hard-fail
+            ./dont-create-logdir-during-build.patch
+          ];
+          buildInputs = commonBuildInputs ++ [
+            libdrm
+            mesa
+          ];
+          propagatedBuildInputs =
+            attrs.propagatedBuildInputs or [ ]
+            ++ [ xorg.libpciaccess ]
+            ++ commonPropagatedBuildInputs
+            ++ lib.optionals stdenv.hostPlatform.isLinux [
+              udev
+            ];
+          depsBuildBuild = [ buildPackages.stdenv.cc ];
+          prePatch = lib.optionalString stdenv.hostPlatform.isMusl ''
+            export CFLAGS+=" -D__uid_t=uid_t -D__gid_t=gid_t"
+          '';
+          configureFlags =
+            [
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
+            ]
+            ++ lib.optionals stdenv.hostPlatform.isMusl [
+              "--disable-tls"
+            ];
+
+          env.NIX_CFLAGS_COMPILE = toString [
+            # Needed with GCC 12
+            "-Wno-error=array-bounds"
+          ];
+
+          postInstall = ''
+            rm -fr $out/share/X11/xkb/compiled # otherwise X will try to write in it
+            ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others
+              cd "$dev"
+              for f in include/xorg/*.h; do
+                sed "1i#line 1 \"${attrs.pname}-${attrs.version}/$f\"" -i "$f"
+              done
+            )
+          '';
+          passthru = attrs.passthru // {
+            inherit version; # needed by virtualbox guest additions
+          };
+        }
+      else
+        {
+          nativeBuildInputs = attrs.nativeBuildInputs ++ [
+            autoreconfHook
+            bootstrap_cmds
+            xorg.utilmacros
+            xorg.fontutil
+          ];
+          buildInputs = commonBuildInputs ++ [
+            bootstrap_cmds
+            automake
+            autoconf
+            Xplugin
+            Carbon
+            Cocoa
+            mesa
+          ];
+          propagatedBuildInputs = commonPropagatedBuildInputs ++ [
+            xorg.libAppleWM
+            xorg.xorgproto
+          ];
+
+          patches = [
+            # XQuartz patchset
+            (fetchpatch {
+              url = "https://github.com/XQuartz/xorg-server/commit/e88fd6d785d5be477d5598e70d105ffb804771aa.patch";
+              sha256 = "1q0a30m1qj6ai924afz490xhack7rg4q3iig2gxsjjh98snikr1k";
+              name = "use-cppflags-not-cflags.patch";
+            })
+            (fetchpatch {
+              url = "https://github.com/XQuartz/xorg-server/commit/75ee9649bcfe937ac08e03e82fd45d9e18110ef4.patch";
+              sha256 = "1vlfylm011y00j8mig9zy6gk9bw2b4ilw2qlsc6la49zi3k0i9fg";
+              name = "use-old-mitrapezoids-and-mitriangles-routines.patch";
+            })
+            (fetchpatch {
+              url = "https://github.com/XQuartz/xorg-server/commit/c58f47415be79a6564a9b1b2a62c2bf866141e73.patch";
+              sha256 = "19sisqzw8x2ml4lfrwfvavc2jfyq2bj5xcf83z89jdxg8g1gdd1i";
+              name = "revert-fb-changes-1.patch";
+            })
+            (fetchpatch {
+              url = "https://github.com/XQuartz/xorg-server/commit/56e6f1f099d2821e5002b9b05b715e7b251c0c97.patch";
+              sha256 = "0zm9g0g1jvy79sgkvy0rjm6ywrdba2xjd1nsnjbxjccckbr6i396";
+              name = "revert-fb-changes-2.patch";
+            })
+            ./darwin/bundle_main.patch
+            ./darwin/stub.patch
+          ];
+
+          postPatch =
+            attrs.postPatch
+            + ''
+              substituteInPlace hw/xquartz/mach-startup/stub.c \
+                --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
+            '';
+
+          configureFlags = [
+            # note: --enable-xquartz is auto
+            "CPPFLAGS=-I${./darwin/dri}"
+            "--disable-glamor"
+            "--with-default-font-path="
+            "--with-apple-application-name=XQuartz"
+            "--with-apple-applications-dir=\${out}/Applications"
+            "--with-bundle-id-prefix=org.nixos.xquartz"
+            "--with-sha1=CommonCrypto"
+            "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
+            "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
+            "--with-xkb-output=$out/share/X11/xkb/compiled"
+            "--without-dtrace" # requires Command Line Tools for Xcode
+          ];
+          preConfigure = ''
+            mkdir -p $out/Applications
+            export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-error"
+            substituteInPlace hw/xquartz/pbproxy/Makefile.in --replace -F/System -F${ApplicationServices}
+          '';
+          postInstall = ''
+            rm -fr $out/share/X11/xkb/compiled
+
+            cp -rT ${darwinOtherX}/bin $out/bin
+            rm -f $out/bin/X
+            ln -s Xquartz $out/bin/X
+
+            cp ${darwinOtherX}/share/man -rT $out/share/man
+          '';
+          passthru = attrs.passthru // {
+            inherit version;
+          };
+        }
+    )
+  );
 
   # xvfb is used by a bunch of things to run tests
   # and doesn't support hardware accelerated rendering
   # so remove it from the rebuild heavy path for mesa
-  xvfb = super.xorgserver.overrideAttrs(old: {
-    configureFlags = [
-      "--enable-xvfb"
-      "--disable-xorg"
-      "--disable-xquartz"
-      "--disable-xwayland"
-      "--disable-glamor"
-      "--disable-glx"
-      "--disable-dri"
-      "--disable-dri2"
-      "--disable-dri3"
-      "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
-      "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
-      "--with-xkb-output=$out/share/X11/xkb/compiled"
-    ] ++ lib.optional stdenv.hostPlatform.isDarwin [
-      "--without-dtrace"
-    ];
+  xvfb = prev.xorgserver.overrideAttrs (old: {
+    configureFlags =
+      [
+        "--enable-xvfb"
+        "--disable-xorg"
+        "--disable-xquartz"
+        "--disable-xwayland"
+        "--disable-glamor"
+        "--disable-glx"
+        "--disable-dri"
+        "--disable-dri2"
+        "--disable-dri3"
+        "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
+        "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
+        "--with-xkb-output=$out/share/X11/xkb/compiled"
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin [
+        "--without-dtrace"
+      ];
 
-    buildInputs = old.buildInputs ++ [
-      xorg.pixman
-      xorg.libXfont2
-      xorg.xtrans
-      xorg.libxcvt
-    ] ++ lib.optional stdenv.hostPlatform.isDarwin [ Xplugin ];
+    buildInputs =
+      old.buildInputs
+      ++ [
+        xorg.pixman
+        xorg.libXfont2
+        xorg.xtrans
+        xorg.libxcvt
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin [ Xplugin ];
   });
 
-  lndir = super.lndir.overrideAttrs (attrs: {
-    buildInputs = [];
+  lndir = prev.lndir.overrideAttrs (attrs: {
+    buildInputs = [ ];
     nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
     preConfigure = ''
       export XPROTO_CFLAGS=" "
@@ -954,64 +1354,85 @@ self: super:
         --replace '_X_NORETURN' '__attribute__((noreturn))' \
         --replace 'n_dirs--;' ""
     '';
-    meta = attrs.meta // { mainProgram = "lndir"; };
+    meta = attrs.meta // {
+      mainProgram = "lndir";
+    };
   });
 
-  twm = super.twm.overrideAttrs (attrs: {
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [bison flex];
-    meta = attrs.meta // { mainProgram = "twm"; };
+  twm = prev.twm.overrideAttrs (attrs: {
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [
+      bison
+      flex
+    ];
+    meta = attrs.meta // {
+      mainProgram = "twm";
+    };
   });
 
-  xauth = super.xauth.overrideAttrs (attrs: {
+  xauth = prev.xauth.overrideAttrs (attrs: {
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
 
-  xbacklight = addMainProgram super.xbacklight { };
-  xclock = addMainProgram super.xclock { };
-  xcmsdb = addMainProgram super.xcmsdb { };
-  xcompmgr = addMainProgram super.xcompmgr { };
-  xconsole = addMainProgram super.xconsole { };
-  xcursorgen = addMainProgram super.xcursorgen { };
+  xbacklight = addMainProgram prev.xbacklight { };
+  xclock = addMainProgram prev.xclock { };
+  xcmsdb = addMainProgram prev.xcmsdb { };
+  xcompmgr = addMainProgram prev.xcompmgr { };
+  xconsole = addMainProgram prev.xconsole { };
+  xcursorgen = addMainProgram prev.xcursorgen { };
 
-  xcursorthemes = super.xcursorthemes.overrideAttrs (attrs: {
+  xcursorthemes = prev.xcursorthemes.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ xorg.xcursorgen ];
     buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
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
+    (prev.xinit.override {
+      stdenv = if isDarwin then clangStdenv else stdenv;
+    }).overrideAttrs
+      (attrs: {
+        nativeBuildInputs = attrs.nativeBuildInputs ++ lib.optional isDarwin bootstrap_cmds;
+        depsBuildBuild = [ buildPackages.stdenv.cc ];
+        configureFlags =
+          [
+            "--with-xserver=${xorg.xorgserver.out}/bin/X"
+          ]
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
 
-  xf86videointel = super.xf86videointel.overrideAttrs (attrs: {
+  xf86videointel = prev.xf86videointel.overrideAttrs (attrs: {
     # the update script only works with released tarballs :-/
     name = "xf86-video-intel-2021-01-15";
     src = fetchFromGitLab {
@@ -1022,17 +1443,28 @@ self: super:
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
 
-  xf86videoopenchrome = super.xf86videoopenchrome.overrideAttrs (attrs: {
+  xf86videoopenchrome = prev.xf86videoopenchrome.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.libXv ];
     patches = [
       # Pull upstream fix for -fno-common toolchains.
@@ -1044,7 +1476,7 @@ self: super:
     ];
   });
 
-  xf86videoxgi = super.xf86videoxgi.overrideAttrs (attrs: {
+  xf86videoxgi = prev.xf86videoxgi.overrideAttrs (attrs: {
     patches = [
       # fixes invalid open mode
       # https://cgit.freedesktop.org/xorg/driver/xf86-video-xgi/commit/?id=bd94c475035739b42294477cff108e0c5f15ef67
@@ -1065,51 +1497,55 @@ self: super:
     ];
   });
 
-  xfd = addMainProgram super.xfd { };
-  xfontsel = addMainProgram super.xfontsel { };
-  xfs = addMainProgram super.xfs { };
-  xfsinfo = addMainProgram super.xfsinfo { };
-  xgamma = addMainProgram super.xgamma { };
-  xgc = addMainProgram super.xgc { };
-  xhost = addMainProgram super.xhost { };
-  xinput = addMainProgram super.xinput { };
-  xkbevd = addMainProgram super.xkbevd { };
-  xkbprint = addMainProgram super.xkbprint { };
-  xkill = addMainProgram super.xkill { };
-  xload = addMainProgram super.xload { };
-  xlsatoms = addMainProgram super.xlsatoms { };
-  xlsclients = addMainProgram super.xlsclients { };
-  xmag = addMainProgram super.xmag { };
-  xmessage = addMainProgram super.xmessage { };
-  xmodmap = addMainProgram super.xmodmap { };
-  xmore = addMainProgram super.xmore { };
-
-  xorgcffiles = super.xorgcffiles.overrideAttrs (attrs: {
+  xfd = addMainProgram prev.xfd { };
+  xfontsel = addMainProgram prev.xfontsel { };
+  xfs = addMainProgram prev.xfs { };
+  xfsinfo = addMainProgram prev.xfsinfo { };
+  xgamma = addMainProgram prev.xgamma { };
+  xgc = addMainProgram prev.xgc { };
+  xhost = addMainProgram prev.xhost { };
+  xinput = addMainProgram prev.xinput { };
+  xkbevd = addMainProgram prev.xkbevd { };
+  xkbprint = addMainProgram prev.xkbprint { };
+  xkill = addMainProgram prev.xkill { };
+  xload = addMainProgram prev.xload { };
+  xlsatoms = addMainProgram prev.xlsatoms { };
+  xlsclients = addMainProgram prev.xlsclients { };
+  xmag = addMainProgram prev.xmag { };
+  xmessage = addMainProgram prev.xmessage { };
+  xmodmap = addMainProgram prev.xmodmap { };
+  xmore = addMainProgram prev.xmore { };
+
+  xorgcffiles = prev.xorgcffiles.overrideAttrs (attrs: {
     postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace $out/lib/X11/config/darwin.cf --replace "/usr/bin/" ""
     '';
   });
 
-  xorgdocs = super.xorgdocs.overrideAttrs (attrs: {
+  xorgdocs = prev.xorgdocs.overrideAttrs (attrs: {
     # This makes the man pages discoverable by the default man,
     # since it looks for packages in $PATH
     postInstall = "mkdir $out/bin";
   });
 
-  xpr = addMainProgram super.xpr { };
-  xprop = addMainProgram super.xprop { };
+  xpr = addMainProgram prev.xpr { };
+  xprop = addMainProgram prev.xprop { };
 
-  xrdb = super.xrdb.overrideAttrs (attrs: {
+  xrdb = prev.xrdb.overrideAttrs (attrs: {
     configureFlags = [ "--with-cpp=${mcpp}/bin/mcpp" ];
-    meta = attrs.meta // { mainProgram = "xrdb"; };
+    meta = attrs.meta // {
+      mainProgram = "xrdb";
+    };
   });
 
-  sessreg = super.sessreg.overrideAttrs (attrs: {
+  sessreg = prev.sessreg.overrideAttrs (attrs: {
     preBuild = "sed -i 's|gcc -E|gcc -E -P|' man/Makefile";
-    meta = attrs.meta // { mainProgram = "sessreg"; };
+    meta = attrs.meta // {
+      mainProgram = "sessreg";
+    };
   });
 
-  xrandr = super.xrandr.overrideAttrs (attrs: {
+  xrandr = prev.xrandr.overrideAttrs (attrs: {
     postInstall = ''
       rm $out/bin/xkeystone
     '';
@@ -1118,17 +1554,17 @@ self: super:
     };
   });
 
-  xrefresh = addMainProgram super.xrefresh { };
-  xset = addMainProgram super.xset { };
-  xsetroot = addMainProgram super.xsetroot { };
-  xsm = addMainProgram super.xsm { };
-  xstdcmap = addMainProgram super.xstdcmap { };
-  xwd = addMainProgram super.xwd { };
-  xwininfo = addMainProgram super.xwininfo { };
-  xwud = addMainProgram super.xwud { };
+  xrefresh = addMainProgram prev.xrefresh { };
+  xset = addMainProgram prev.xset { };
+  xsetroot = addMainProgram prev.xsetroot { };
+  xsm = addMainProgram prev.xsm { };
+  xstdcmap = addMainProgram prev.xstdcmap { };
+  xwd = addMainProgram prev.xwd { };
+  xwininfo = addMainProgram prev.xwininfo { };
+  xwud = addMainProgram prev.xwud { };
 
   # convert Type1 vector fonts to OpenType fonts
-  fontbitstreamtype1 = super.fontbitstreamtype1.overrideAttrs (attrs: {
+  fontbitstreamtype1 = prev.fontbitstreamtype1.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ fontforge ];
 
     postBuild = ''
@@ -1178,13 +1614,17 @@ self: super:
       "fontjismisc"
     ];
 
-    setLicense = license: name:
-      super.${name}.overrideAttrs (attrs: {
-        meta = attrs.meta // { inherit license; };
+    setLicense =
+      license: name:
+      prev.${name}.overrideAttrs (attrs: {
+        meta = attrs.meta // {
+          inherit license;
+        };
       });
-    mapNamesToAttrs = f: names: lib.listToAttrs (lib.zipListsWith lib.nameValuePair names (map f names));
+    mapNamesToAttrs =
+      f: names: lib.listToAttrs (lib.zipListsWith lib.nameValuePair names (map f names));
 
   in
-    mapNamesToAttrs (setLicense lib.licenses.unfreeRedistributable) redist //
-    mapNamesToAttrs (setLicense lib.licenses.unfree) unfree
+  mapNamesToAttrs (setLicense lib.licenses.unfreeRedistributable) redist
+  // mapNamesToAttrs (setLicense lib.licenses.unfree) unfree
 )
