From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pkgs.xorg: rename self & super to final & prev in overrides.nix
Date: Wed, 26 Jun 2024 00:28:14 +0000
Message-ID: <322521.patch.40c147db5f95@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/40c147db5f957e021a48ca2db1aa2cdf0c845c8c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 320 ++++++++++++++--------------
 1 file changed, 160 insertions(+), 160 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 4ae48decb09a..f6c33ebd1d21 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -81,7 +81,7 @@ let
       };
     });
 in
-self: super:
+final: prev:
 {
   wrapWithXFileSearchPathHook = callPackage (
     {
@@ -112,25 +112,25 @@ self: super:
       )
   ) { };
 
-  appres = addMainProgram super.appres { };
+  appres = addMainProgram prev.appres { };
 
-  bdftopcf = super.bdftopcf.overrideAttrs (attrs: {
+  bdftopcf = prev.bdftopcf.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
     meta = attrs.meta // {
       mainProgram = "bdftopcf";
     };
   });
 
-  bitmap = addMainProgram super.bitmap { };
+  bitmap = addMainProgram prev.bitmap { };
 
-  editres = super.editres.overrideAttrs (attrs: {
+  editres = prev.editres.overrideAttrs (attrs: {
     hardeningDisable = [ "format" ];
     meta = attrs.meta // {
       mainProgram = "editres";
     };
   });
 
-  fontmiscmisc = super.fontmiscmisc.overrideAttrs (attrs: {
+  fontmiscmisc = prev.fontmiscmisc.overrideAttrs (attrs: {
     postInstall = ''
       ALIASFILE=${xorg.fontalias}/share/fonts/X11/misc/fonts.alias
       test -f $ALIASFILE
@@ -138,18 +138,18 @@ self: super:
     '';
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
     patches = [
@@ -172,7 +172,7 @@ self: super:
 
   mkfontdir = xorg.mkfontscale;
 
-  libxcb = super.libxcb.overrideAttrs (attrs: {
+  libxcb = prev.libxcb.overrideAttrs (attrs: {
     # $dev/include/xcb/xcb.h includes pthread.h
     propagatedBuildInputs =
       attrs.propagatedBuildInputs or [ ]
@@ -218,7 +218,7 @@ self: super:
     };
   });
 
-  libxcvt = super.libxcvt.overrideAttrs (
+  libxcvt = prev.libxcvt.overrideAttrs (
     {
       meta ? { },
       ...
@@ -232,7 +232,7 @@ self: super:
     }
   );
 
-  libX11 = super.libX11.overrideAttrs (attrs: {
+  libX11 = prev.libX11.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -255,14 +255,14 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
-  libAppleWM = super.libAppleWM.overrideAttrs (attrs: {
+  libAppleWM = prev.libAppleWM.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ ApplicationServices ];
     preConfigure = ''
       substituteInPlace src/Makefile.in --replace -F/System -F${ApplicationServices}
     '';
   });
 
-  libXau = super.libXau.overrideAttrs (attrs: {
+  libXau = prev.libXau.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -270,7 +270,7 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
-  libXdmcp = super.libXdmcp.overrideAttrs (attrs: {
+  libXdmcp = prev.libXdmcp.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -281,13 +281,13 @@ self: super:
     };
   });
 
-  libXtst = super.libXtst.overrideAttrs (attrs: {
+  libXtst = prev.libXtst.overrideAttrs (attrs: {
     meta = attrs.meta // {
       pkgConfigModules = [ "xtst" ];
     };
   });
 
-  libXfont = super.libXfont.overrideAttrs (attrs: {
+  libXfont = prev.libXfont.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -297,32 +297,32 @@ self: super:
     configureFlags = lib.optional isDarwin "CFLAGS=-O0";
   });
 
-  libXxf86vm = super.libXxf86vm.overrideAttrs (attrs: {
+  libXxf86vm = prev.libXxf86vm.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ];
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libXxf86dga = super.libXxf86dga.overrideAttrs (attrs: {
+  libXxf86dga = prev.libXxf86dga.overrideAttrs (attrs: {
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libXxf86misc = super.libXxf86misc.overrideAttrs (attrs: {
+  libXxf86misc = prev.libXxf86misc.overrideAttrs (attrs: {
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libdmx = super.libdmx.overrideAttrs (attrs: {
+  libdmx = prev.libdmx.overrideAttrs (attrs: {
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libFS = super.libFS.overrideAttrs (attrs: {
+  libFS = prev.libFS.overrideAttrs (attrs: {
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
-  libWindowsWM = super.libWindowsWM.overrideAttrs (attrs: {
+  libWindowsWM = prev.libWindowsWM.overrideAttrs (attrs: {
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  listres = addMainProgram super.listres { };
+  listres = addMainProgram prev.listres { };
 
-  xdpyinfo = super.xdpyinfo.overrideAttrs (attrs: {
+  xdpyinfo = prev.xdpyinfo.overrideAttrs (attrs: {
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
     preConfigure =
       attrs.preConfigure or ""
@@ -335,7 +335,7 @@ self: super:
     };
   });
 
-  xdm = super.xdm.overrideAttrs (attrs: {
+  xdm = prev.xdm.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ libxcrypt ];
     configureFlags =
       attrs.configureFlags or [ ]
@@ -355,7 +355,7 @@ self: super:
   # Propagate some build inputs because of header file dependencies.
   # Note: most of these are in Requires.private, so maybe builder.sh
   # should propagate them automatically.
-  libXt = super.libXt.overrideAttrs (attrs: {
+  libXt = prev.libXt.overrideAttrs (attrs: {
     preConfigure = ''
       sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
     '';
@@ -371,7 +371,7 @@ self: super:
     ];
   });
 
-  luit = super.luit.overrideAttrs (attrs: {
+  luit = prev.luit.overrideAttrs (attrs: {
     # See https://bugs.freedesktop.org/show_bug.cgi?id=47792
     # Once the bug is fixed upstream, this can be removed.
     configureFlags = [ "--disable-selective-werror" ];
@@ -382,7 +382,7 @@ self: super:
     };
   });
 
-  libICE = super.libICE.overrideAttrs (attrs: {
+  libICE = prev.libICE.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -390,7 +390,7 @@ self: super:
     ];
   });
 
-  libXcomposite = super.libXcomposite.overrideAttrs (attrs: {
+  libXcomposite = prev.libXcomposite.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -398,7 +398,7 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXfixes ];
   });
 
-  libXaw = super.libXaw.overrideAttrs (attrs: {
+  libXaw = prev.libXaw.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -407,21 +407,21 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXmu ];
   });
 
-  libXcursor = super.libXcursor.overrideAttrs (attrs: {
+  libXcursor = prev.libXcursor.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ];
   });
 
-  libXdamage = super.libXdamage.overrideAttrs (attrs: {
+  libXdamage = prev.libXdamage.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ];
   });
 
-  libXft = super.libXft.overrideAttrs (attrs: {
+  libXft = prev.libXft.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -442,7 +442,7 @@ self: super:
     };
   });
 
-  libXext = super.libXext.overrideAttrs (attrs: {
+  libXext = prev.libXext.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -456,14 +456,14 @@ self: super:
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXfixes = super.libXfixes.overrideAttrs (attrs: {
+  libXfixes = prev.libXfixes.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ];
   });
 
-  libXi = super.libXi.overrideAttrs (attrs: {
+  libXi = prev.libXi.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -479,7 +479,7 @@ self: super:
       ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
   });
 
-  libXinerama = super.libXinerama.overrideAttrs (attrs: {
+  libXinerama = prev.libXinerama.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -487,7 +487,7 @@ self: super:
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXmu = super.libXmu.overrideAttrs (attrs: {
+  libXmu = prev.libXmu.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -496,7 +496,7 @@ self: super:
     buildFlags = [ "BITMAP_DEFINES='-DBITMAPDIR=\"/no-such-path\"'" ];
   });
 
-  libXrandr = super.libXrandr.overrideAttrs (attrs: {
+  libXrandr = prev.libXrandr.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -505,7 +505,7 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libXrender ];
   });
 
-  libSM = super.libSM.overrideAttrs (attrs: {
+  libSM = prev.libSM.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -514,7 +514,7 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libICE ];
   });
 
-  libXrender = super.libXrender.overrideAttrs (attrs: {
+  libXrender = prev.libXrender.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -524,7 +524,7 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
-  libXres = super.libXres.overrideAttrs (attrs: {
+  libXres = prev.libXres.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -534,12 +534,12 @@ self: super:
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXScrnSaver = super.libXScrnSaver.overrideAttrs (attrs: {
+  libXScrnSaver = prev.libXScrnSaver.overrideAttrs (attrs: {
     buildInputs = with xorg; attrs.buildInputs ++ [ utilmacros ];
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXv = super.libXv.overrideAttrs (attrs: {
+  libXv = prev.libXv.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -548,7 +548,7 @@ self: super:
     configureFlags = attrs.configureFlags or [ ] ++ malloc0ReturnsNullCrossFlag;
   });
 
-  libXvMC = super.libXvMC.overrideAttrs (attrs: {
+  libXvMC = prev.libXvMC.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -558,14 +558,14 @@ self: super:
     buildInputs = attrs.buildInputs ++ [ xorg.xorgproto ];
   });
 
-  libXp = super.libXp.overrideAttrs (attrs: {
+  libXp = prev.libXp.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ];
   });
 
-  libXpm = super.libXpm.overrideAttrs (attrs: {
+  libXpm = prev.libXpm.overrideAttrs (attrs: {
     outputs = [
       "bin"
       "dev"
@@ -578,7 +578,7 @@ self: super:
     };
   });
 
-  libXpresent = super.libXpresent.overrideAttrs (attrs: {
+  libXpresent = prev.libXpresent.overrideAttrs (attrs: {
     buildInputs =
       with xorg;
       attrs.buildInputs
@@ -589,21 +589,21 @@ self: super:
       ];
   });
 
-  libxkbfile = super.libxkbfile.overrideAttrs (attrs: {
+  libxkbfile = prev.libxkbfile.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to avoid propagation
   });
 
-  libxshmfence = super.libxshmfence.overrideAttrs (attrs: {
+  libxshmfence = prev.libxshmfence.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to avoid propagation
   });
 
-  libpciaccess = super.libpciaccess.overrideAttrs (attrs: {
+  libpciaccess = prev.libpciaccess.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [
       meson
       ninja
@@ -642,14 +642,14 @@ self: super:
     };
   });
 
-  libpthreadstubs = super.libpthreadstubs.overrideAttrs (attrs: {
+  libpthreadstubs = prev.libpthreadstubs.overrideAttrs (attrs: {
     # only contains a pkgconfig file on linux and windows
     meta = attrs.meta // {
       platforms = lib.platforms.unix ++ lib.platforms.windows;
     };
   });
 
-  setxkbmap = super.setxkbmap.overrideAttrs (attrs: {
+  setxkbmap = prev.setxkbmap.overrideAttrs (attrs: {
     postInstall = ''
       mkdir -p $out/share/man/man7
       ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
@@ -660,13 +660,13 @@ self: super:
     };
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
 
-  utilmacros = super.utilmacros.overrideAttrs (attrs: {
+  utilmacros = prev.utilmacros.overrideAttrs (attrs: {
     # not needed for releases, we propagate the needed tools
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
       automake
@@ -675,9 +675,9 @@ self: super:
     ];
   });
 
-  viewres = addMainProgram super.viewres { };
+  viewres = addMainProgram prev.viewres { };
 
-  x11perf = super.x11perf.overrideAttrs (attrs: {
+  x11perf = prev.x11perf.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [
       freetype
       fontconfig
@@ -687,23 +687,23 @@ self: super:
     };
   });
 
-  xcalc = addMainProgram super.xcalc { };
+  xcalc = addMainProgram prev.xcalc { };
 
-  xcbutil = super.xcbutil.overrideAttrs (attrs: {
+  xcbutil = prev.xcbutil.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ];
   });
 
-  xcbutilerrors = super.xcbutilerrors.overrideAttrs (attrs: {
+  xcbutilerrors = prev.xcbutilerrors.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to get rid of propagating others
   });
 
-  xcbutilcursor = super.xcbutilcursor.overrideAttrs (attrs: {
+  xcbutilcursor = prev.xcbutilcursor.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -713,35 +713,35 @@ self: super:
     };
   });
 
-  xcbutilimage = super.xcbutilimage.overrideAttrs (attrs: {
+  xcbutilimage = prev.xcbutilimage.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to get rid of propagating others
   });
 
-  xcbutilkeysyms = super.xcbutilkeysyms.overrideAttrs (attrs: {
+  xcbutilkeysyms = prev.xcbutilkeysyms.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to get rid of propagating others
   });
 
-  xcbutilrenderutil = super.xcbutilrenderutil.overrideAttrs (attrs: {
+  xcbutilrenderutil = prev.xcbutilrenderutil.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to get rid of propagating others
   });
 
-  xcbutilwm = super.xcbutilwm.overrideAttrs (attrs: {
+  xcbutilwm = prev.xcbutilwm.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
     ]; # mainly to get rid of propagating others
   });
 
-  xf86inputevdev = super.xf86inputevdev.overrideAttrs (attrs: {
+  xf86inputevdev = prev.xf86inputevdev.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -750,27 +750,27 @@ self: super:
     configureFlags = [ "--with-sdkdir=${placeholder "dev"}/include/xorg" ];
   });
 
-  xf86inputmouse = super.xf86inputmouse.overrideAttrs (attrs: {
+  xf86inputmouse = prev.xf86inputmouse.overrideAttrs (attrs: {
     configureFlags = [ "--with-sdkdir=${placeholder "out"}/include/xorg" ];
     meta = attrs.meta // {
       broken = isDarwin; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputmouse.x86_64-darwin
     };
   });
 
-  xf86inputjoystick = super.xf86inputjoystick.overrideAttrs (attrs: {
+  xf86inputjoystick = prev.xf86inputjoystick.overrideAttrs (attrs: {
     configureFlags = [ "--with-sdkdir=${placeholder "out"}/include/xorg" ];
     meta = attrs.meta // {
       broken = isDarwin; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputjoystick.x86_64-darwin
     };
   });
 
-  xf86inputkeyboard = super.xf86inputkeyboard.overrideAttrs (attrs: {
+  xf86inputkeyboard = prev.xf86inputkeyboard.overrideAttrs (attrs: {
     meta = attrs.meta // {
       platforms = lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
     };
   });
 
-  xf86inputlibinput = super.xf86inputlibinput.overrideAttrs (attrs: {
+  xf86inputlibinput = prev.xf86inputlibinput.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -778,7 +778,7 @@ self: super:
     configureFlags = [ "--with-sdkdir=${placeholder "dev"}/include/xorg" ];
   });
 
-  xf86inputsynaptics = super.xf86inputsynaptics.overrideAttrs (attrs: {
+  xf86inputsynaptics = prev.xf86inputsynaptics.overrideAttrs (attrs: {
     outputs = [
       "out"
       "dev"
@@ -789,7 +789,7 @@ self: super:
     ];
   });
 
-  xf86inputvmmouse = super.xf86inputvmmouse.overrideAttrs (attrs: {
+  xf86inputvmmouse = prev.xf86inputvmmouse.overrideAttrs (attrs: {
     configureFlags = [
       "--sysconfdir=${placeholder "out"}/etc"
       "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
@@ -804,75 +804,75 @@ self: super:
     };
   });
 
-  xf86inputvoid = brokenOnDarwin super.xf86inputvoid; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputvoid.x86_64-darwin
-  xf86videodummy = brokenOnDarwin super.xf86videodummy; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videodummy.x86_64-darwin
+  xf86inputvoid = brokenOnDarwin prev.xf86inputvoid; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputvoid.x86_64-darwin
+  xf86videodummy = brokenOnDarwin prev.xf86videodummy; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videodummy.x86_64-darwin
 
   # Obsolete drivers that don't compile anymore.
-  xf86videoark = super.xf86videoark.overrideAttrs (attrs: {
+  xf86videoark = prev.xf86videoark.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videogeode = super.xf86videogeode.overrideAttrs (attrs: {
+  xf86videogeode = prev.xf86videogeode.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videoglide = super.xf86videoglide.overrideAttrs (attrs: {
+  xf86videoglide = prev.xf86videoglide.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videoi128 = super.xf86videoi128.overrideAttrs (attrs: {
+  xf86videoi128 = prev.xf86videoi128.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videonewport = super.xf86videonewport.overrideAttrs (attrs: {
+  xf86videonewport = prev.xf86videonewport.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videos3virge = super.xf86videos3virge.overrideAttrs (attrs: {
+  xf86videos3virge = prev.xf86videos3virge.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videotga = super.xf86videotga.overrideAttrs (attrs: {
+  xf86videotga = prev.xf86videotga.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videov4l = super.xf86videov4l.overrideAttrs (attrs: {
+  xf86videov4l = prev.xf86videov4l.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videovoodoo = super.xf86videovoodoo.overrideAttrs (attrs: {
+  xf86videovoodoo = prev.xf86videovoodoo.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
-  xf86videowsfb = super.xf86videowsfb.overrideAttrs (attrs: {
+  xf86videowsfb = prev.xf86videowsfb.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = true;
     };
   });
 
-  xf86videoomap = super.xf86videoomap.overrideAttrs (attrs: {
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
     buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
   });
 
-  xf86videoglint = super.xf86videoglint.overrideAttrs (attrs: {
+  xf86videoglint = prev.xf86videoglint.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [ autoreconfHook ];
     buildInputs = attrs.buildInputs ++ [ xorg.utilmacros ];
     # https://gitlab.freedesktop.org/xorg/driver/xf86-video-glint/-/issues/1
@@ -881,25 +881,25 @@ self: super:
     };
   });
 
-  xf86videosuncg6 = super.xf86videosuncg6.overrideAttrs (attrs: {
+  xf86videosuncg6 = prev.xf86videosuncg6.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = isDarwin;
     }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosuncg6.x86_64-darwin
   });
 
-  xf86videosunffb = super.xf86videosunffb.overrideAttrs (attrs: {
+  xf86videosunffb = prev.xf86videosunffb.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = isDarwin;
     }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunffb.x86_64-darwin
   });
 
-  xf86videosunleo = super.xf86videosunleo.overrideAttrs (attrs: {
+  xf86videosunleo = prev.xf86videosunleo.overrideAttrs (attrs: {
     meta = attrs.meta // {
       broken = isDarwin;
     }; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86videosunleo.x86_64-darwin
   });
 
-  xf86videovmware = super.xf86videovmware.overrideAttrs (attrs: {
+  xf86videovmware = prev.xf86videovmware.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [
       mesa
       mesa.driversdev
@@ -914,11 +914,11 @@ self: super:
     };
   });
 
-  xf86videoqxl = super.xf86videoqxl.overrideAttrs (attrs: {
+  xf86videoqxl = prev.xf86videoqxl.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ spice-protocol ];
   });
 
-  xf86videosiliconmotion = super.xf86videosiliconmotion.overrideAttrs (attrs: {
+  xf86videosiliconmotion = prev.xf86videosiliconmotion.overrideAttrs (attrs: {
     meta = attrs.meta // {
       platforms = [
         "i686-linux"
@@ -927,31 +927,31 @@ self: super:
     };
   });
 
-  xdriinfo = super.xdriinfo.overrideAttrs (attrs: {
+  xdriinfo = prev.xdriinfo.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ libGL ];
     meta = attrs.meta // {
       mainProgram = "xdriinfo";
     };
   });
 
-  xev = addMainProgram super.xev { };
-  xeyes = addMainProgram super.xeyes { };
+  xev = addMainProgram prev.xev { };
+  xeyes = addMainProgram prev.xeyes { };
 
-  xvinfo = super.xvinfo.overrideAttrs (attrs: {
+  xvinfo = prev.xvinfo.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.libXext ];
     meta = attrs.meta // {
       mainProgram = "xvinfo";
     };
   });
 
-  xkbcomp = super.xkbcomp.overrideAttrs (attrs: {
+  xkbcomp = prev.xkbcomp.overrideAttrs (attrs: {
     configureFlags = [ "--with-xkb-config-root=${xorg.xkeyboardconfig}/share/X11/xkb" ];
     meta = attrs.meta // {
       mainProgram = "xkbcomp";
     };
   });
 
-  xkeyboardconfig = super.xkeyboardconfig.overrideAttrs (attrs: {
+  xkeyboardconfig = prev.xkeyboardconfig.overrideAttrs (attrs: {
     prePatch = ''
       patchShebangs rules/merge.py rules/compat/map-variants.py rules/xml2lst.pl
     '';
@@ -1033,14 +1033,14 @@ self: super:
       postPatch = with lib; concatStrings (mapAttrsToList patchIn layouts);
     });
 
-  xlsfonts = super.xlsfonts.overrideAttrs (attrs: {
+  xlsfonts = prev.xlsfonts.overrideAttrs (attrs: {
     meta = attrs.meta // {
       license = lib.licenses.mit;
       mainProgram = "xlsfonts";
     };
   });
 
-  xorgproto = super.xorgproto.overrideAttrs (attrs: {
+  xorgproto = prev.xorgproto.overrideAttrs (attrs: {
     buildInputs = [ ];
     propagatedBuildInputs = [ ];
     nativeBuildInputs = attrs.nativeBuildInputs ++ [
@@ -1063,7 +1063,7 @@ self: super:
 
   xorgserver =
     with xorg;
-    super.xorgserver.overrideAttrs (
+    prev.xorgserver.overrideAttrs (
       attrs_passed:
       let
         attrs = attrs_passed // {
@@ -1271,7 +1271,7 @@ self: super:
       )
     );
 
-  lndir = super.lndir.overrideAttrs (attrs: {
+  lndir = prev.lndir.overrideAttrs (attrs: {
     buildInputs = [ ];
     nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
     preConfigure = ''
@@ -1290,7 +1290,7 @@ self: super:
     };
   });
 
-  twm = super.twm.overrideAttrs (attrs: {
+  twm = prev.twm.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [
       bison
       flex
@@ -1300,7 +1300,7 @@ self: super:
     };
   });
 
-  xauth = super.xauth.overrideAttrs (attrs: {
+  xauth = prev.xauth.overrideAttrs (attrs: {
     doCheck = false; # fails
     preConfigure =
       attrs.preConfigure or ""
@@ -1313,21 +1313,21 @@ self: super:
     };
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
 
   xinit =
-    (super.xinit.override { stdenv = if isDarwin then clangStdenv else stdenv; }).overrideAttrs
+    (prev.xinit.override { stdenv = if isDarwin then clangStdenv else stdenv; }).overrideAttrs
       (attrs: {
         nativeBuildInputs = attrs.nativeBuildInputs ++ lib.optional isDarwin bootstrap_cmds;
         depsBuildBuild = [ buildPackages.stdenv.cc ];
@@ -1359,7 +1359,7 @@ self: super:
         };
       });
 
-  xf86videointel = super.xf86videointel.overrideAttrs (attrs: {
+  xf86videointel = prev.xf86videointel.overrideAttrs (attrs: {
     # the update script only works with released tarballs :-/
     name = "xf86-video-intel-2021-01-15";
     src = fetchFromGitLab {
@@ -1391,7 +1391,7 @@ self: super:
     };
   });
 
-  xf86videoopenchrome = super.xf86videoopenchrome.overrideAttrs (attrs: {
+  xf86videoopenchrome = prev.xf86videoopenchrome.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.libXv ];
     patches = [
       # Pull upstream fix for -fno-common toolchains.
@@ -1403,7 +1403,7 @@ self: super:
     ];
   });
 
-  xf86videoxgi = super.xf86videoxgi.overrideAttrs (attrs: {
+  xf86videoxgi = prev.xf86videoxgi.overrideAttrs (attrs: {
     patches = [
       # fixes invalid open mode
       # https://cgit.freedesktop.org/xorg/driver/xf86-video-xgi/commit/?id=bd94c475035739b42294477cff108e0c5f15ef67
@@ -1424,55 +1424,55 @@ self: super:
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
     postInstall = lib.optionalString stdenv.isDarwin ''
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
     meta = attrs.meta // {
       mainProgram = "xrdb";
     };
   });
 
-  sessreg = super.sessreg.overrideAttrs (attrs: {
+  sessreg = prev.sessreg.overrideAttrs (attrs: {
     preBuild = "sed -i 's|gcc -E|gcc -E -P|' man/Makefile";
     meta = attrs.meta // {
       mainProgram = "sessreg";
     };
   });
 
-  xrandr = super.xrandr.overrideAttrs (attrs: {
+  xrandr = prev.xrandr.overrideAttrs (attrs: {
     postInstall = ''
       rm $out/bin/xkeystone
     '';
@@ -1481,17 +1481,17 @@ self: super:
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
@@ -1542,7 +1542,7 @@ self: super:
 
     setLicense =
       license: name:
-      super.${name}.overrideAttrs (attrs: {
+      prev.${name}.overrideAttrs (attrs: {
         meta = attrs.meta // {
           inherit license;
         };
