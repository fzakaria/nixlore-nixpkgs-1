From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xpra: move to by-name
Date: Sat, 19 Apr 2025 03:41:10 +0000
Message-ID: <399942.patch.b9fc04084eb0@nixpkgs.nixlore.dev>
In-Reply-To: <399942@nixpkgs.nixlore.dev>
References: <399942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399942/commits/b9fc04084eb024bba316879dc11a031183ece3e9
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra/0002-Constant-DPI.patch  |  96 ++++++
 .../xp/xpra/0003-fix-pointer-limits.patch     |  39 +++
 pkgs/by-name/xp/xpra/fix-122159.patch         |  18 ++
 pkgs/by-name/xp/xpra/fix-41106.patch          |  15 +
 pkgs/by-name/xp/xpra/nvenc.pc                 |  11 +
 pkgs/by-name/xp/xpra/package.nix              | 299 ++++++++++++++++++
 pkgs/by-name/xp/xpra/update.sh                |   5 +
 pkgs/tools/X11/xpra/0002-Constant-DPI.patch   |  96 ------
 .../X11/xpra/0003-fix-pointer-limits.patch    |  39 ---
 pkgs/tools/X11/xpra/default.nix               | 299 ------------------
 pkgs/tools/X11/xpra/fix-122159.patch          |  18 --
 pkgs/tools/X11/xpra/fix-41106.patch           |  15 -
 pkgs/tools/X11/xpra/nvenc.pc                  |  11 -
 pkgs/tools/X11/xpra/update.sh                 |   5 -
 pkgs/top-level/all-packages.nix               |   2 -
 15 files changed, 483 insertions(+), 485 deletions(-)
 create mode 100644 pkgs/by-name/xp/xpra/0002-Constant-DPI.patch
 create mode 100644 pkgs/by-name/xp/xpra/0003-fix-pointer-limits.patch
 create mode 100644 pkgs/by-name/xp/xpra/fix-122159.patch
 create mode 100644 pkgs/by-name/xp/xpra/fix-41106.patch
 create mode 100644 pkgs/by-name/xp/xpra/nvenc.pc
 create mode 100644 pkgs/by-name/xp/xpra/package.nix
 create mode 100755 pkgs/by-name/xp/xpra/update.sh
 delete mode 100644 pkgs/tools/X11/xpra/0002-Constant-DPI.patch
 delete mode 100644 pkgs/tools/X11/xpra/0003-fix-pointer-limits.patch
 delete mode 100644 pkgs/tools/X11/xpra/default.nix
 delete mode 100644 pkgs/tools/X11/xpra/fix-122159.patch
 delete mode 100644 pkgs/tools/X11/xpra/fix-41106.patch
 delete mode 100644 pkgs/tools/X11/xpra/nvenc.pc
 delete mode 100755 pkgs/tools/X11/xpra/update.sh

diff --git a/pkgs/by-name/xp/xpra/0002-Constant-DPI.patch b/pkgs/by-name/xp/xpra/0002-Constant-DPI.patch
new file mode 100644
index 000000000000..f91e53d1e493
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/0002-Constant-DPI.patch
@@ -0,0 +1,96 @@
+--- a/src/dummy.h	2016-12-17 23:02:53.396287041 +0100
++++ b/src/dummy.h	2016-12-17 23:03:30.319616550 +0100
+@@ -51,6 +51,7 @@
+     /* options */
+     OptionInfoPtr Options;
+     Bool swCursor;
++    Bool constantDPI;
+     /* proc pointer */
+     CloseScreenProcPtr CloseScreen;
+     xf86CursorInfoPtr CursorInfo;
+--- a/src/dummy_driver.c	2016-12-14 21:54:20.000000000 +0100
++++ b/src/dummy_driver.c	2016-12-17 23:04:59.916416126 +0100
+@@ -17,6 +17,12 @@
+ /* All drivers using the mi colormap manipulation need this */
+ #include "micmap.h"
+ 
++#ifdef RANDR
++#include "randrstr.h"
++#endif
++
++#include "windowstr.h"
++
+ /* identifying atom needed by magnifiers */
+ #include <X11/Xatom.h>
+ #include "property.h"
+@@ -115,11 +121,15 @@
+ };
+ 
+ typedef enum {
+-    OPTION_SW_CURSOR
++    OPTION_SW_CURSOR,
++    OPTION_CONSTANT_DPI
+ } DUMMYOpts;
+ 
+ static const OptionInfoRec DUMMYOptions[] = {
+     { OPTION_SW_CURSOR,	"SWcursor",	OPTV_BOOLEAN,	{0}, FALSE },
++#ifdef RANDR
++    { OPTION_CONSTANT_DPI,	"ConstantDPI",	OPTV_BOOLEAN,	{0}, FALSE },
++#endif
+     { -1,                  NULL,           OPTV_NONE,	{0}, FALSE }
+ };
+ 
+@@ -359,6 +369,7 @@
+     xf86ProcessOptions(pScrn->scrnIndex, pScrn->options, dPtr->Options);
+ 
+     xf86GetOptValBool(dPtr->Options, OPTION_SW_CURSOR,&dPtr->swCursor);
++    xf86GetOptValBool(dPtr->Options, OPTION_CONSTANT_DPI, &dPtr->constantDPI);
+ 
+     if (device->videoRam != 0) {
+ 	pScrn->videoRam = device->videoRam;
+@@ -639,10 +650,45 @@
+     return TRUE;
+ }
+ 
++const char *XDPY_PROPERTY = "dummy-constant-xdpi";
++const char *YDPY_PROPERTY = "dummy-constant-ydpi";
++static int get_dpi_value(WindowPtr root, const char *property_name, int default_dpi)
++{
++    PropertyPtr prop;
++    Atom type_atom = MakeAtom("CARDINAL", 8, TRUE);
++    Atom prop_atom = MakeAtom(property_name, strlen(property_name), FALSE);
++
++    for (prop = wUserProps(root); prop; prop = prop->next) {
++       if (prop->propertyName == prop_atom && prop->type == type_atom && prop->data) {
++           int v = (int) (*((CARD32 *) prop->data));
++           if ((v>0) && (v<4096)) {
++               xf86DrvMsg(0, X_INFO, "get_constant_dpi_value() found property \"%s\" with value=%i\n", property_name, (int) v);
++               return (int) v;
++           }
++           break;
++       }
++    }
++    return default_dpi;
++}
++
+ /* Mandatory */
+ Bool
+ DUMMYSwitchMode(SWITCH_MODE_ARGS_DECL)
+ {
++    SCRN_INFO_PTR(arg);
++#ifdef RANDR
++    DUMMYPtr dPtr = DUMMYPTR(pScrn);
++    if (dPtr->constantDPI) {
++        int xDpi = get_dpi_value(pScrn->pScreen->root, XDPY_PROPERTY, pScrn->xDpi);
++        int yDpi = get_dpi_value(pScrn->pScreen->root, YDPY_PROPERTY, pScrn->yDpi);
++        //25.4 mm per inch: (254/10)
++        pScrn->pScreen->mmWidth = mode->HDisplay * 254 / xDpi / 10;
++        pScrn->pScreen->mmHeight = mode->VDisplay * 254 / yDpi / 10;
++        xf86DrvMsg(pScrn->scrnIndex, X_INFO, "mm(dpi %ix%i)=%ix%i\n", xDpi, yDpi, pScrn->pScreen->mmWidth, pScrn->pScreen->mmHeight);
++        RRScreenSizeNotify(pScrn->pScreen);
++        RRTellChanged(pScrn->pScreen);
++    }
++#endif
+     return TRUE;
+ }
+ 
diff --git a/pkgs/by-name/xp/xpra/0003-fix-pointer-limits.patch b/pkgs/by-name/xp/xpra/0003-fix-pointer-limits.patch
new file mode 100644
index 000000000000..3dbb6fd179ff
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/0003-fix-pointer-limits.patch
@@ -0,0 +1,39 @@
+--- xf86-video-dummy-0.3.6/src/dummy_driver.c	2014-11-05 19:24:02.668656601 +0700
++++ xf86-video-dummy-0.3.6.new/src/dummy_driver.c	2014-11-05 19:37:53.076061853 +0700
+@@ -55,6 +55,9 @@
+ #include <X11/extensions/xf86dgaproto.h>
+ #endif
+ 
++/* Needed for fixing pointer limits on resize */
++#include "inputstr.h"
++
+ /* Mandatory functions */
+ static const OptionInfoRec *	DUMMYAvailableOptions(int chipid, int busid);
+ static void     DUMMYIdentify(int flags);
+@@ -713,6 +716,26 @@
+         RRTellChanged(pScrn->pScreen);
+     }
+ #endif
++    //ensure the screen dimensions are also updated:
++    pScrn->pScreen->width = mode->HDisplay;
++    pScrn->pScreen->height = mode->VDisplay;
++    pScrn->virtualX = mode->HDisplay;
++    pScrn->virtualY = mode->VDisplay;
++    pScrn->frameX1 = mode->HDisplay;
++    pScrn->frameY1 = mode->VDisplay;
++
++    //ensure the pointer uses the new limits too:
++    DeviceIntPtr pDev;
++    SpritePtr pSprite;
++    for (pDev = inputInfo.devices; pDev; pDev = pDev->next) {
++        if (pDev->spriteInfo!=NULL && pDev->spriteInfo->sprite!=NULL) {
++            pSprite = pDev->spriteInfo->sprite;
++            pSprite->hotLimits.x2 = mode->HDisplay;
++            pSprite->hotLimits.y2 = mode->VDisplay;
++            pSprite->physLimits.x2 = mode->HDisplay;
++            pSprite->physLimits.y2 = mode->VDisplay;
++        }
++    }
+     return TRUE;
+ }
+ 
diff --git a/pkgs/by-name/xp/xpra/fix-122159.patch b/pkgs/by-name/xp/xpra/fix-122159.patch
new file mode 100644
index 000000000000..58efa07e790d
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/fix-122159.patch
@@ -0,0 +1,18 @@
+diff --git a/xpra/scripts/main.py b/xpra/scripts/main.py
+index 7806612e05..4c7a0ec2dd 100755
+--- a/xpra/scripts/main.py
++++ b/xpra/scripts/main.py
+@@ -444,13 +444,7 @@ def run_mode(script_file: str, cmdline, error_cb, options, args, full_mode: str,
+             "seamless", "desktop", "shadow", "shadow-screen", "expand",
+             "upgrade", "upgrade-seamless", "upgrade-desktop",
+     ) and not display_is_remote and options.daemon and use_systemd_run(options.systemd_run):
+-        # make sure we run via the same interpreter,
+-        # inject it into the command line if we have to:
+         argv = list(cmdline)
+-        if argv[0].find("python") < 0:
+-            major, minor = sys.version_info.major, sys.version_info.minor
+-            python = which("python%i.%i" % (major, minor)) or which("python%i" % major) or which("python") or "python"
+-            argv.insert(0, python)
+         return systemd_run_wrap(mode, argv, options.systemd_run_args, user=getuid() != 0)
+     configure_env(options.env)
+     configure_logging(options, mode)
diff --git a/pkgs/by-name/xp/xpra/fix-41106.patch b/pkgs/by-name/xp/xpra/fix-41106.patch
new file mode 100644
index 000000000000..84061106323c
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/fix-41106.patch
@@ -0,0 +1,15 @@
+diff --git a/xpra/server/util.py b/xpra/server/util.py
+index 401a9fb959..678e2ce745 100644
+--- a/xpra/server/util.py
++++ b/xpra/server/util.py
+@@ -175,6 +175,10 @@ def xpra_env_shell_script(socket_dir: str, env: dict[str, str]) -> str:
+ 
+ 
+ def xpra_runner_shell_script(xpra_file: str, starting_dir: str) -> str:
++    # Nixpkgs contortion:
++    # xpra_file points to a shell wrapper, not to the python script.
++    dirname, basename = os.path.split(xpra_file)
++    xpra_file = os.path.join(dirname, "."+basename+"-wrapped")
+     # We ignore failures in cd'ing, b/c it's entirely possible that we were
+     # started from some temporary directory and all paths are absolute.
+     qdir = sh_quotemeta(starting_dir)
diff --git a/pkgs/by-name/xp/xpra/nvenc.pc b/pkgs/by-name/xp/xpra/nvenc.pc
new file mode 100644
index 000000000000..6d8d916a0251
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/nvenc.pc
@@ -0,0 +1,11 @@
+prefix=@out@
+includedir=${prefix}/include
+libdir=@nvidia_x11@/lib
+
+Name: nvenc
+Description: NVENC
+Version: 10
+Requires:
+Conflicts:
+Libs: -L${libdir} -lnvidia-encode
+Cflags: -I${includedir}
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
new file mode 100644
index 000000000000..3f2ab18d5fc4
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -0,0 +1,299 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  runCommand,
+  writeText,
+  wrapGAppsHook3,
+  withNvenc ? false,
+  atk,
+  cairo,
+  cudatoolkit,
+  cudaPackages,
+  ffmpeg,
+  gdk-pixbuf,
+  getopt,
+  glib,
+  gobject-introspection,
+  gst_all_1,
+  gtk3,
+  libappindicator,
+  libfakeXinerama,
+  librsvg,
+  libvpx,
+  libwebp,
+  systemd,
+  lz4,
+  nv-codec-headers-10,
+  nvidia_x11 ? null,
+  pam,
+  pandoc,
+  pango,
+  pulseaudioFull,
+  python3,
+  stdenv,
+  util-linux,
+  which,
+  x264,
+  x265,
+  libavif,
+  libspng,
+  openh264,
+  libyuv,
+  xauth,
+  xdg-utils,
+  xorg,
+  xorgserver,
+  xxHash,
+  clang,
+  withHtml ? true,
+  xpra-html5,
+}@args:
+
+let
+  inherit (python3.pkgs) cython buildPythonApplication;
+
+  xf86videodummy = xorg.xf86videodummy.overrideDerivation (p: {
+    patches = [
+      # patch provided by Xpra upstream
+      ./0002-Constant-DPI.patch
+      # https://github.com/Xpra-org/xpra/issues/349
+      ./0003-fix-pointer-limits.patch
+    ];
+  });
+
+  xorgModulePaths = writeText "module-paths" ''
+    Section "Files"
+      ModulePath "${xorgserver}/lib/xorg/modules"
+      ModulePath "${xorgserver}/lib/xorg/modules/extensions"
+      ModulePath "${xorgserver}/lib/xorg/modules/drivers"
+      ModulePath "${xf86videodummy}/lib/xorg/modules/drivers"
+    EndSection
+  '';
+
+  nvencHeaders =
+    runCommand "nvenc-headers"
+      {
+        inherit nvidia_x11;
+      }
+      ''
+        mkdir -p $out/include $out/lib/pkgconfig
+        cp ${nv-codec-headers-10}/include/ffnvcodec/nvEncodeAPI.h $out/include
+        substituteAll ${./nvenc.pc} $out/lib/pkgconfig/nvenc.pc
+      '';
+
+  nvjpegHeaders = runCommand "nvjpeg-headers" { } ''
+    mkdir -p $out/include $out/lib/pkgconfig
+    substituteAll ${cudaPackages.libnvjpeg.dev}/share/pkgconfig/nvjpeg.pc $out/lib/pkgconfig/nvjpeg.pc
+  '';
+in
+buildPythonApplication rec {
+  pname = "xpra";
+  version = "6.2.5";
+
+  stdenv = if withNvenc then cudaPackages.backendStdenv else args.stdenv;
+
+  src = fetchFromGitHub {
+    owner = "Xpra-org";
+    repo = "xpra";
+    tag = "v${version}";
+    hash = "sha256-XY8NZhWCRLjpgq0dOClzftvMR7g/X64b+OYyjOGC/lM=";
+  };
+
+  patches = [
+    ./fix-41106.patch # https://github.com/NixOS/nixpkgs/issues/41106
+    ./fix-122159.patch # https://github.com/NixOS/nixpkgs/issues/122159
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace xpra/platform/posix/features.py \
+      --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
+
+    patchShebangs --build fs/bin/build_cuda_kernels.py
+  '';
+
+  INCLUDE_DIRS = "${pam}/include";
+
+  nativeBuildInputs = [
+    clang
+    gobject-introspection
+    pkg-config
+    wrapGAppsHook3
+    pandoc
+  ] ++ lib.optional withNvenc cudatoolkit;
+
+  buildInputs =
+    with xorg;
+    [
+      libX11
+      libXcomposite
+      libXdamage
+      libXfixes
+      libXi
+      libxkbfile
+      libXrandr
+      libXrender
+      libXres
+      libXtst
+      xorgproto
+    ]
+    ++ (with gst_all_1; [
+      gst-libav
+      gst-vaapi
+      gst-plugins-ugly
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gstreamer
+    ])
+    ++ [
+      atk.out
+      cairo
+      cython
+      ffmpeg
+      gdk-pixbuf
+      glib
+      gtk3
+      libappindicator
+      librsvg
+      libvpx
+      libwebp
+      lz4
+      pam
+      pango
+      x264
+      x265
+      libavif
+      libspng
+      openh264
+      libyuv
+      xxHash
+      systemd
+    ]
+    ++ lib.optional withNvenc [
+      nvencHeaders
+      nvjpegHeaders
+    ];
+
+  propagatedBuildInputs =
+    with python3.pkgs;
+    (
+      [
+        cryptography
+        dbus-python
+        gst-python
+        idna
+        lz4
+        netifaces
+        numpy
+        opencv4
+        pam
+        paramiko
+        pillow
+        pycairo
+        pycrypto
+        pycups
+        pygobject3
+        pyinotify
+        pyopengl
+        pyopengl-accelerate
+        python-uinput
+        pyxdg
+        rencode
+        invoke
+        aioquic
+        uvloop
+        pyopenssl
+      ]
+      ++ lib.optionals withNvenc [
+        pycuda
+        pynvml
+      ]
+    );
+
+  # error: 'import_cairo' defined but not used
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-function";
+
+  setupPyBuildFlags =
+    [
+      "--with-Xdummy"
+      "--without-Xdummy_wrapper"
+      "--without-strict"
+      "--with-gtk3"
+      # Override these, setup.py checks for headers in /usr/* paths
+      "--with-pam"
+      "--with-vsock"
+    ]
+    ++ lib.optional withNvenc [
+      "--with-nvenc"
+      "--with-nvjpeg_encoder"
+    ];
+
+  dontWrapGApps = true;
+
+  preFixup =
+    ''
+      makeWrapperArgs+=(
+        "''${gappsWrapperArgs[@]}"
+        --set XPRA_INSTALL_PREFIX "$out"
+        --set XPRA_COMMAND "$out/bin/xpra"
+        --set XPRA_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb"
+        --set XORG_CONFIG_PREFIX ""
+        --prefix LD_LIBRARY_PATH : ${libfakeXinerama}/lib
+        --prefix PATH : ${
+          lib.makeBinPath [
+            getopt
+            xorgserver
+            xauth
+            which
+            util-linux
+            pulseaudioFull
+          ]
+        }
+    ''
+    + lib.optionalString withNvenc ''
+      --prefix LD_LIBRARY_PATH : ${nvidia_x11}/lib
+    ''
+    + ''
+      )
+    '';
+
+  postInstall =
+    ''
+      # append module paths to xorg.conf
+      cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
+      cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf
+
+      # make application icon visible to desktop environemnts
+      icon_dir="$out/share/icons/hicolor/64x64/apps"
+      mkdir -p "$icon_dir"
+      ln -sr "$out/share/icons/xpra.png" "$icon_dir"
+    ''
+    + lib.optionalString withHtml ''
+      ln -s ${xpra-html5}/share/xpra/www $out/share/xpra/www;
+    '';
+
+  doCheck = false;
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit xf86videodummy;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    homepage = "https://xpra.org/";
+    downloadPage = "https://xpra.org/src/";
+    description = "Persistent remote applications for X";
+    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      offline
+      numinit
+      mvnetbiz
+      lucasew
+    ];
+  };
+}
diff --git a/pkgs/by-name/xp/xpra/update.sh b/pkgs/by-name/xp/xpra/update.sh
new file mode 100755
index 000000000000..c1b408a0beef
--- /dev/null
+++ b/pkgs/by-name/xp/xpra/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl perl common-updater-scripts
+
+version=$(curl https://xpra.org/src/ | perl -ne 'print "$1\n" if /xpra-([[:digit:].]+)\./' | sort -V | tail -n1)
+update-source-version xpra "$version"
diff --git a/pkgs/tools/X11/xpra/0002-Constant-DPI.patch b/pkgs/tools/X11/xpra/0002-Constant-DPI.patch
deleted file mode 100644
index f91e53d1e493..000000000000
--- a/pkgs/tools/X11/xpra/0002-Constant-DPI.patch
+++ /dev/null
@@ -1,96 +0,0 @@
---- a/src/dummy.h	2016-12-17 23:02:53.396287041 +0100
-+++ b/src/dummy.h	2016-12-17 23:03:30.319616550 +0100
-@@ -51,6 +51,7 @@
-     /* options */
-     OptionInfoPtr Options;
-     Bool swCursor;
-+    Bool constantDPI;
-     /* proc pointer */
-     CloseScreenProcPtr CloseScreen;
-     xf86CursorInfoPtr CursorInfo;
---- a/src/dummy_driver.c	2016-12-14 21:54:20.000000000 +0100
-+++ b/src/dummy_driver.c	2016-12-17 23:04:59.916416126 +0100
-@@ -17,6 +17,12 @@
- /* All drivers using the mi colormap manipulation need this */
- #include "micmap.h"
- 
-+#ifdef RANDR
-+#include "randrstr.h"
-+#endif
-+
-+#include "windowstr.h"
-+
- /* identifying atom needed by magnifiers */
- #include <X11/Xatom.h>
- #include "property.h"
-@@ -115,11 +121,15 @@
- };
- 
- typedef enum {
--    OPTION_SW_CURSOR
-+    OPTION_SW_CURSOR,
-+    OPTION_CONSTANT_DPI
- } DUMMYOpts;
- 
- static const OptionInfoRec DUMMYOptions[] = {
-     { OPTION_SW_CURSOR,	"SWcursor",	OPTV_BOOLEAN,	{0}, FALSE },
-+#ifdef RANDR
-+    { OPTION_CONSTANT_DPI,	"ConstantDPI",	OPTV_BOOLEAN,	{0}, FALSE },
-+#endif
-     { -1,                  NULL,           OPTV_NONE,	{0}, FALSE }
- };
- 
-@@ -359,6 +369,7 @@
-     xf86ProcessOptions(pScrn->scrnIndex, pScrn->options, dPtr->Options);
- 
-     xf86GetOptValBool(dPtr->Options, OPTION_SW_CURSOR,&dPtr->swCursor);
-+    xf86GetOptValBool(dPtr->Options, OPTION_CONSTANT_DPI, &dPtr->constantDPI);
- 
-     if (device->videoRam != 0) {
- 	pScrn->videoRam = device->videoRam;
-@@ -639,10 +650,45 @@
-     return TRUE;
- }
- 
-+const char *XDPY_PROPERTY = "dummy-constant-xdpi";
-+const char *YDPY_PROPERTY = "dummy-constant-ydpi";
-+static int get_dpi_value(WindowPtr root, const char *property_name, int default_dpi)
-+{
-+    PropertyPtr prop;
-+    Atom type_atom = MakeAtom("CARDINAL", 8, TRUE);
-+    Atom prop_atom = MakeAtom(property_name, strlen(property_name), FALSE);
-+
-+    for (prop = wUserProps(root); prop; prop = prop->next) {
-+       if (prop->propertyName == prop_atom && prop->type == type_atom && prop->data) {
-+           int v = (int) (*((CARD32 *) prop->data));
-+           if ((v>0) && (v<4096)) {
-+               xf86DrvMsg(0, X_INFO, "get_constant_dpi_value() found property \"%s\" with value=%i\n", property_name, (int) v);
-+               return (int) v;
-+           }
-+           break;
-+       }
-+    }
-+    return default_dpi;
-+}
-+
- /* Mandatory */
- Bool
- DUMMYSwitchMode(SWITCH_MODE_ARGS_DECL)
- {
-+    SCRN_INFO_PTR(arg);
-+#ifdef RANDR
-+    DUMMYPtr dPtr = DUMMYPTR(pScrn);
-+    if (dPtr->constantDPI) {
-+        int xDpi = get_dpi_value(pScrn->pScreen->root, XDPY_PROPERTY, pScrn->xDpi);
-+        int yDpi = get_dpi_value(pScrn->pScreen->root, YDPY_PROPERTY, pScrn->yDpi);
-+        //25.4 mm per inch: (254/10)
-+        pScrn->pScreen->mmWidth = mode->HDisplay * 254 / xDpi / 10;
-+        pScrn->pScreen->mmHeight = mode->VDisplay * 254 / yDpi / 10;
-+        xf86DrvMsg(pScrn->scrnIndex, X_INFO, "mm(dpi %ix%i)=%ix%i\n", xDpi, yDpi, pScrn->pScreen->mmWidth, pScrn->pScreen->mmHeight);
-+        RRScreenSizeNotify(pScrn->pScreen);
-+        RRTellChanged(pScrn->pScreen);
-+    }
-+#endif
-     return TRUE;
- }
- 
diff --git a/pkgs/tools/X11/xpra/0003-fix-pointer-limits.patch b/pkgs/tools/X11/xpra/0003-fix-pointer-limits.patch
deleted file mode 100644
index 3dbb6fd179ff..000000000000
--- a/pkgs/tools/X11/xpra/0003-fix-pointer-limits.patch
+++ /dev/null
@@ -1,39 +0,0 @@
---- xf86-video-dummy-0.3.6/src/dummy_driver.c	2014-11-05 19:24:02.668656601 +0700
-+++ xf86-video-dummy-0.3.6.new/src/dummy_driver.c	2014-11-05 19:37:53.076061853 +0700
-@@ -55,6 +55,9 @@
- #include <X11/extensions/xf86dgaproto.h>
- #endif
- 
-+/* Needed for fixing pointer limits on resize */
-+#include "inputstr.h"
-+
- /* Mandatory functions */
- static const OptionInfoRec *	DUMMYAvailableOptions(int chipid, int busid);
- static void     DUMMYIdentify(int flags);
-@@ -713,6 +716,26 @@
-         RRTellChanged(pScrn->pScreen);
-     }
- #endif
-+    //ensure the screen dimensions are also updated:
-+    pScrn->pScreen->width = mode->HDisplay;
-+    pScrn->pScreen->height = mode->VDisplay;
-+    pScrn->virtualX = mode->HDisplay;
-+    pScrn->virtualY = mode->VDisplay;
-+    pScrn->frameX1 = mode->HDisplay;
-+    pScrn->frameY1 = mode->VDisplay;
-+
-+    //ensure the pointer uses the new limits too:
-+    DeviceIntPtr pDev;
-+    SpritePtr pSprite;
-+    for (pDev = inputInfo.devices; pDev; pDev = pDev->next) {
-+        if (pDev->spriteInfo!=NULL && pDev->spriteInfo->sprite!=NULL) {
-+            pSprite = pDev->spriteInfo->sprite;
-+            pSprite->hotLimits.x2 = mode->HDisplay;
-+            pSprite->hotLimits.y2 = mode->VDisplay;
-+            pSprite->physLimits.x2 = mode->HDisplay;
-+            pSprite->physLimits.y2 = mode->VDisplay;
-+        }
-+    }
-     return TRUE;
- }
- 
diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
deleted file mode 100644
index 3f2ab18d5fc4..000000000000
--- a/pkgs/tools/X11/xpra/default.nix
+++ /dev/null
@@ -1,299 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  runCommand,
-  writeText,
-  wrapGAppsHook3,
-  withNvenc ? false,
-  atk,
-  cairo,
-  cudatoolkit,
-  cudaPackages,
-  ffmpeg,
-  gdk-pixbuf,
-  getopt,
-  glib,
-  gobject-introspection,
-  gst_all_1,
-  gtk3,
-  libappindicator,
-  libfakeXinerama,
-  librsvg,
-  libvpx,
-  libwebp,
-  systemd,
-  lz4,
-  nv-codec-headers-10,
-  nvidia_x11 ? null,
-  pam,
-  pandoc,
-  pango,
-  pulseaudioFull,
-  python3,
-  stdenv,
-  util-linux,
-  which,
-  x264,
-  x265,
-  libavif,
-  libspng,
-  openh264,
-  libyuv,
-  xauth,
-  xdg-utils,
-  xorg,
-  xorgserver,
-  xxHash,
-  clang,
-  withHtml ? true,
-  xpra-html5,
-}@args:
-
-let
-  inherit (python3.pkgs) cython buildPythonApplication;
-
-  xf86videodummy = xorg.xf86videodummy.overrideDerivation (p: {
-    patches = [
-      # patch provided by Xpra upstream
-      ./0002-Constant-DPI.patch
-      # https://github.com/Xpra-org/xpra/issues/349
-      ./0003-fix-pointer-limits.patch
-    ];
-  });
-
-  xorgModulePaths = writeText "module-paths" ''
-    Section "Files"
-      ModulePath "${xorgserver}/lib/xorg/modules"
-      ModulePath "${xorgserver}/lib/xorg/modules/extensions"
-      ModulePath "${xorgserver}/lib/xorg/modules/drivers"
-      ModulePath "${xf86videodummy}/lib/xorg/modules/drivers"
-    EndSection
-  '';
-
-  nvencHeaders =
-    runCommand "nvenc-headers"
-      {
-        inherit nvidia_x11;
-      }
-      ''
-        mkdir -p $out/include $out/lib/pkgconfig
-        cp ${nv-codec-headers-10}/include/ffnvcodec/nvEncodeAPI.h $out/include
-        substituteAll ${./nvenc.pc} $out/lib/pkgconfig/nvenc.pc
-      '';
-
-  nvjpegHeaders = runCommand "nvjpeg-headers" { } ''
-    mkdir -p $out/include $out/lib/pkgconfig
-    substituteAll ${cudaPackages.libnvjpeg.dev}/share/pkgconfig/nvjpeg.pc $out/lib/pkgconfig/nvjpeg.pc
-  '';
-in
-buildPythonApplication rec {
-  pname = "xpra";
-  version = "6.2.5";
-
-  stdenv = if withNvenc then cudaPackages.backendStdenv else args.stdenv;
-
-  src = fetchFromGitHub {
-    owner = "Xpra-org";
-    repo = "xpra";
-    tag = "v${version}";
-    hash = "sha256-XY8NZhWCRLjpgq0dOClzftvMR7g/X64b+OYyjOGC/lM=";
-  };
-
-  patches = [
-    ./fix-41106.patch # https://github.com/NixOS/nixpkgs/issues/41106
-    ./fix-122159.patch # https://github.com/NixOS/nixpkgs/issues/122159
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace xpra/platform/posix/features.py \
-      --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
-
-    patchShebangs --build fs/bin/build_cuda_kernels.py
-  '';
-
-  INCLUDE_DIRS = "${pam}/include";
-
-  nativeBuildInputs = [
-    clang
-    gobject-introspection
-    pkg-config
-    wrapGAppsHook3
-    pandoc
-  ] ++ lib.optional withNvenc cudatoolkit;
-
-  buildInputs =
-    with xorg;
-    [
-      libX11
-      libXcomposite
-      libXdamage
-      libXfixes
-      libXi
-      libxkbfile
-      libXrandr
-      libXrender
-      libXres
-      libXtst
-      xorgproto
-    ]
-    ++ (with gst_all_1; [
-      gst-libav
-      gst-vaapi
-      gst-plugins-ugly
-      gst-plugins-bad
-      gst-plugins-base
-      gst-plugins-good
-      gstreamer
-    ])
-    ++ [
-      atk.out
-      cairo
-      cython
-      ffmpeg
-      gdk-pixbuf
-      glib
-      gtk3
-      libappindicator
-      librsvg
-      libvpx
-      libwebp
-      lz4
-      pam
-      pango
-      x264
-      x265
-      libavif
-      libspng
-      openh264
-      libyuv
-      xxHash
-      systemd
-    ]
-    ++ lib.optional withNvenc [
-      nvencHeaders
-      nvjpegHeaders
-    ];
-
-  propagatedBuildInputs =
-    with python3.pkgs;
-    (
-      [
-        cryptography
-        dbus-python
-        gst-python
-        idna
-        lz4
-        netifaces
-        numpy
-        opencv4
-        pam
-        paramiko
-        pillow
-        pycairo
-        pycrypto
-        pycups
-        pygobject3
-        pyinotify
-        pyopengl
-        pyopengl-accelerate
-        python-uinput
-        pyxdg
-        rencode
-        invoke
-        aioquic
-        uvloop
-        pyopenssl
-      ]
-      ++ lib.optionals withNvenc [
-        pycuda
-        pynvml
-      ]
-    );
-
-  # error: 'import_cairo' defined but not used
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-function";
-
-  setupPyBuildFlags =
-    [
-      "--with-Xdummy"
-      "--without-Xdummy_wrapper"
-      "--without-strict"
-      "--with-gtk3"
-      # Override these, setup.py checks for headers in /usr/* paths
-      "--with-pam"
-      "--with-vsock"
-    ]
-    ++ lib.optional withNvenc [
-      "--with-nvenc"
-      "--with-nvjpeg_encoder"
-    ];
-
-  dontWrapGApps = true;
-
-  preFixup =
-    ''
-      makeWrapperArgs+=(
-        "''${gappsWrapperArgs[@]}"
-        --set XPRA_INSTALL_PREFIX "$out"
-        --set XPRA_COMMAND "$out/bin/xpra"
-        --set XPRA_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb"
-        --set XORG_CONFIG_PREFIX ""
-        --prefix LD_LIBRARY_PATH : ${libfakeXinerama}/lib
-        --prefix PATH : ${
-          lib.makeBinPath [
-            getopt
-            xorgserver
-            xauth
-            which
-            util-linux
-            pulseaudioFull
-          ]
-        }
-    ''
-    + lib.optionalString withNvenc ''
-      --prefix LD_LIBRARY_PATH : ${nvidia_x11}/lib
-    ''
-    + ''
-      )
-    '';
-
-  postInstall =
-    ''
-      # append module paths to xorg.conf
-      cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
-      cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf
-
-      # make application icon visible to desktop environemnts
-      icon_dir="$out/share/icons/hicolor/64x64/apps"
-      mkdir -p "$icon_dir"
-      ln -sr "$out/share/icons/xpra.png" "$icon_dir"
-    ''
-    + lib.optionalString withHtml ''
-      ln -s ${xpra-html5}/share/xpra/www $out/share/xpra/www;
-    '';
-
-  doCheck = false;
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    inherit xf86videodummy;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://xpra.org/";
-    downloadPage = "https://xpra.org/src/";
-    description = "Persistent remote applications for X";
-    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${version}";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      offline
-      numinit
-      mvnetbiz
-      lucasew
-    ];
-  };
-}
diff --git a/pkgs/tools/X11/xpra/fix-122159.patch b/pkgs/tools/X11/xpra/fix-122159.patch
deleted file mode 100644
index 58efa07e790d..000000000000
--- a/pkgs/tools/X11/xpra/fix-122159.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/xpra/scripts/main.py b/xpra/scripts/main.py
-index 7806612e05..4c7a0ec2dd 100755
---- a/xpra/scripts/main.py
-+++ b/xpra/scripts/main.py
-@@ -444,13 +444,7 @@ def run_mode(script_file: str, cmdline, error_cb, options, args, full_mode: str,
-             "seamless", "desktop", "shadow", "shadow-screen", "expand",
-             "upgrade", "upgrade-seamless", "upgrade-desktop",
-     ) and not display_is_remote and options.daemon and use_systemd_run(options.systemd_run):
--        # make sure we run via the same interpreter,
--        # inject it into the command line if we have to:
-         argv = list(cmdline)
--        if argv[0].find("python") < 0:
--            major, minor = sys.version_info.major, sys.version_info.minor
--            python = which("python%i.%i" % (major, minor)) or which("python%i" % major) or which("python") or "python"
--            argv.insert(0, python)
-         return systemd_run_wrap(mode, argv, options.systemd_run_args, user=getuid() != 0)
-     configure_env(options.env)
-     configure_logging(options, mode)
diff --git a/pkgs/tools/X11/xpra/fix-41106.patch b/pkgs/tools/X11/xpra/fix-41106.patch
deleted file mode 100644
index 84061106323c..000000000000
--- a/pkgs/tools/X11/xpra/fix-41106.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/xpra/server/util.py b/xpra/server/util.py
-index 401a9fb959..678e2ce745 100644
---- a/xpra/server/util.py
-+++ b/xpra/server/util.py
-@@ -175,6 +175,10 @@ def xpra_env_shell_script(socket_dir: str, env: dict[str, str]) -> str:
- 
- 
- def xpra_runner_shell_script(xpra_file: str, starting_dir: str) -> str:
-+    # Nixpkgs contortion:
-+    # xpra_file points to a shell wrapper, not to the python script.
-+    dirname, basename = os.path.split(xpra_file)
-+    xpra_file = os.path.join(dirname, "."+basename+"-wrapped")
-     # We ignore failures in cd'ing, b/c it's entirely possible that we were
-     # started from some temporary directory and all paths are absolute.
-     qdir = sh_quotemeta(starting_dir)
diff --git a/pkgs/tools/X11/xpra/nvenc.pc b/pkgs/tools/X11/xpra/nvenc.pc
deleted file mode 100644
index 6d8d916a0251..000000000000
--- a/pkgs/tools/X11/xpra/nvenc.pc
+++ /dev/null
@@ -1,11 +0,0 @@
-prefix=@out@
-includedir=${prefix}/include
-libdir=@nvidia_x11@/lib
-
-Name: nvenc
-Description: NVENC
-Version: 10
-Requires:
-Conflicts:
-Libs: -L${libdir} -lnvidia-encode
-Cflags: -I${includedir}
diff --git a/pkgs/tools/X11/xpra/update.sh b/pkgs/tools/X11/xpra/update.sh
deleted file mode 100755
index c1b408a0beef..000000000000
--- a/pkgs/tools/X11/xpra/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl perl common-updater-scripts
-
-version=$(curl https://xpra.org/src/ | perl -ne 'print "$1\n" if /xpra-([[:digit:].]+)\./' | sort -V | tail -n1)
-update-source-version xpra "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2abd37ee859..42c4df87aaeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16818,8 +16818,6 @@ with pkgs;
 
   libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
 
-  xpra = callPackage ../tools/X11/xpra { };
-
   xmp = callPackage ../applications/audio/xmp {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio;
   };
