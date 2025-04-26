From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] imake: refactor and move to pkgs/by-name from xorg namespace
Date: Sat, 26 Apr 2025 18:53:47 +0000
Message-ID: <402102.patch.55931479b27e@nixpkgs.nixlore.dev>
In-Reply-To: <402102@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102/commits/55931479b27ef262202ea5847a731c8abd696bdd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../im/imake/cc-wrapper-uberhack.patch        | 13 +++
 .../im/imake/disable-autodetection.patch      | 41 +++++++++
 pkgs/by-name/im/imake/package.nix             | 84 +++++++++++++++++++
 pkgs/by-name/im/imake/setup-hook.sh           | 19 +++++
 pkgs/by-name/im/imake/x11-build-hook.sh       |  6 ++
 pkgs/servers/x11/xorg/default.nix             | 34 +-------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 .../x11/xorg/imake-cc-wrapper-uberhack.patch  | 13 ---
 pkgs/servers/x11/xorg/imake-setup-hook.sh     | 19 -----
 pkgs/servers/x11/xorg/imake.patch             | 41 ---------
 pkgs/servers/x11/xorg/imake.sh                |  6 --
 pkgs/servers/x11/xorg/overrides.nix           | 23 -----
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 13 files changed, 167 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/by-name/im/imake/cc-wrapper-uberhack.patch
 create mode 100644 pkgs/by-name/im/imake/disable-autodetection.patch
 create mode 100644 pkgs/by-name/im/imake/package.nix
 create mode 100644 pkgs/by-name/im/imake/setup-hook.sh
 create mode 100644 pkgs/by-name/im/imake/x11-build-hook.sh
 delete mode 100644 pkgs/servers/x11/xorg/imake-cc-wrapper-uberhack.patch
 delete mode 100644 pkgs/servers/x11/xorg/imake-setup-hook.sh
 delete mode 100644 pkgs/servers/x11/xorg/imake.patch
 delete mode 100644 pkgs/servers/x11/xorg/imake.sh

diff --git a/pkgs/by-name/im/imake/cc-wrapper-uberhack.patch b/pkgs/by-name/im/imake/cc-wrapper-uberhack.patch
new file mode 100644
index 000000000000..fe079eeb42a7
--- /dev/null
+++ b/pkgs/by-name/im/imake/cc-wrapper-uberhack.patch
@@ -0,0 +1,13 @@
+diff --git a/imake.c b/imake.c
+index c20cd4a..ec2589b 100644
+--- a/imake.c
++++ b/imake.c
+@@ -959,7 +959,7 @@ get_libc_version(FILE *inFile)
+ {
+   char aout[4096], *tmpdir;
+   FILE *fp;
+-  const char *format = "%s -o %s -x c -";
++  const char *format = "f=$(mktemp imakeXXXXXX.c); cat > $f; %s $f -o %s";
+   char *cc;
+   int len;
+   char *command;
diff --git a/pkgs/by-name/im/imake/disable-autodetection.patch b/pkgs/by-name/im/imake/disable-autodetection.patch
new file mode 100644
index 000000000000..e8ce66cdee00
--- /dev/null
+++ b/pkgs/by-name/im/imake/disable-autodetection.patch
@@ -0,0 +1,41 @@
+Disable imake autodetection for:
+- LinuxDistribution to avoid injection of /usr paths
+- gcc to avoid use uf /usr/bin/gcc
+
+https://github.com/NixOS/nixpkgs/issues/135337
+--- a/imake.c
++++ b/imake.c
+@@ -1065,6 +1065,7 @@ get_distrib(FILE *inFile)
+   fprintf (inFile, "%s\n", "#define LinuxWare       11");
+   fprintf (inFile, "%s\n", "#define LinuxYggdrasil  12");
+ 
++#if 0 /* disable system autodetection. Fall through to LinuxUnknown. */
+ # ifdef CROSSCOMPILE
+   if (CrossCompiling) {
+       fprintf (inFile, "%s\n",
+@@ -1090,6 +1091,7 @@ get_distrib(FILE *inFile)
+      * at the content of /etc/debian_version */
+     return;
+   }
++#endif
+   /* what's the definitive way to tell what any particular distribution is? */
+ 
+   fprintf (inFile, "%s\n", "#define DefaultLinuxDistribution LinuxUnknown");
+@@ -1337,6 +1339,7 @@ get_gcc_version(FILE *inFile, char *name)
+ static boolean
+ get_gcc(char *cmd)
+ {
++#if 0 /* disable gcc autodetection. Fall through to explicitly set. */
+   struct stat sb;
+     static const char* gcc_path[] = {
+ #if defined(linux) || \
+@@ -1385,6 +1388,9 @@ get_gcc(char *cmd)
+ 	}
+       }
+     return FALSE;
++#endif
++    strcpy (cmd, IMAKE_COMPILETIME_CPP);
++    return TRUE;
+ }
+ 
+ #ifdef CROSSCOMPILE
diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
new file mode 100644
index 000000000000..a04cbadc8527
--- /dev/null
+++ b/pkgs/by-name/im/imake/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  tradcpp,
+  xorg-cf-files,
+  pkg-config,
+  xorgproto,
+  writeScript,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "imake";
+  version = "1.0.10";
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/util/imake-${finalAttrs.version}.tar.xz";
+    hash = "sha256-dd7LzqjXs1TPNq3JZ15TxHkO495WoUvYe0LI6KrS7PU=";
+  };
+
+  patches = [
+    # Disable imake autodetection for:
+    # - LinuxDistribution to avoid injection of /usr paths
+    # - gcc to avoid use uf /usr/bin/gcc
+    # https://github.com/NixOS/nixpkgs/issues/135337
+    ./disable-autodetection.patch
+    # uberhack to workaround broken 'gcc -x c'
+    #
+    # Our cc-wrapper is broken whenever the '-x' flag is used:
+    # 'gcc -x c foo.c -o bar' doesn't work the same way as 'gcc foo.c -o bar'
+    # does. (Try both with NIX_DEBUG=1.)
+    #
+    # What happens is that passing '-x' causes linker-related flags (such as
+    # -Wl,-dynamic-linker) not to be added, just like if '-c' is passed.
+    # The bug happens outside the multiple-outputs branch as well, but it
+    # doesn't break imake there. It only breaks in multiple-outputs because
+    # linking without -Wl,-dynamic-linker produces a binary with an invalid
+    # ELF interpreter path. (Which arguably, is a bug in its own.)
+    # (copied from the commit message on 0100b270694ecab8aaa13fa5f3d30639b50d7777)
+    ./cc-wrapper-uberhack.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ xorgproto ];
+
+  configureFlags = [
+    "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
+  ];
+
+  env = {
+    CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${
+      if stdenv.hostPlatform.isDarwin then "${tradcpp}/bin/cpp" else "gcc"
+    }\"'";
+  };
+
+  inherit tradcpp xorg-cf-files;
+  setupHook = ./setup-hook.sh;
+  x11BuildHook = ./x11-build-hook.sh;
+
+  passthru = {
+    updateScript = writeScript "update-${finalAttrs.pname}" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p common-updater-scripts
+      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+        --url https://xorg.freedesktop.org/releases/individual/util/ \
+        | sort -V | tail -n1)"
+      update-source-version ${finalAttrs.pname} "$version"
+    '';
+  };
+
+  meta = {
+    description = "Obsolete C preprocessor interface to the make utility";
+    homepage = "https://gitlab.freedesktop.org/xorg/util/imake";
+    license = with lib.licenses; [
+      mitOpenGroup
+      x11
+    ];
+    mainProgram = "imake";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/im/imake/setup-hook.sh b/pkgs/by-name/im/imake/setup-hook.sh
new file mode 100644
index 000000000000..351ffab34d0f
--- /dev/null
+++ b/pkgs/by-name/im/imake/setup-hook.sh
@@ -0,0 +1,19 @@
+export IMAKECPP="@tradcpp@/bin/tradcpp"
+
+imakeConfigurePhase() {
+    runHook preConfigure
+
+    echoCmd 'configuring with imake'
+
+    if [ -z "${imakefile:-}" -a ! -e Imakefile ]; then
+        echo "no Imakefile, doing nothing"
+    else
+        xmkmf -a
+    fi
+
+    runHook postConfigure
+}
+
+if [ -z "${dontUseImakeConfigure-}" -a -z "${configurePhase-}" ]; then
+    configurePhase=imakeConfigurePhase
+fi
diff --git a/pkgs/by-name/im/imake/x11-build-hook.sh b/pkgs/by-name/im/imake/x11-build-hook.sh
new file mode 100644
index 000000000000..4ab5e2ae160b
--- /dev/null
+++ b/pkgs/by-name/im/imake/x11-build-hook.sh
@@ -0,0 +1,6 @@
+preInstall() {
+    mkdir -p $out/lib/X11/config
+    ln -s $xorgcffiles/lib/X11/config/* $out/lib/X11/config
+    #touch $out/lib/X11/config/host.def # !!! hack
+    #touch $out/lib/X11/config/date.def # !!! hack
+}
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 194e3f4b4819..aae4f93e2d49 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -5,6 +5,7 @@
   font-alias,
   font-util,
   gccmakedep,
+  imake,
   libpciaccess,
   libpthread-stubs,
   libxcvt,
@@ -28,6 +29,7 @@ self: with self; {
   inherit
     bdftopcf
     gccmakedep
+    imake
     libpciaccess
     libxcvt
     lndir
@@ -1719,38 +1721,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  imake = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      xorgproto,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "imake";
-      version = "1.0.10";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/util/imake-1.0.10.tar.xz";
-        sha256 = "1xgcsamfij22ggc4p8anvvihwyf4adg6gjdd6v7m9cypm37cppkm";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [ xorgproto ];
-      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      meta = {
-        pkgConfigModules = [ ];
-        platforms = lib.platforms.unix;
-      };
-    })
-  ) { };
-
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   libAppleWM = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index b7ae83e34097..a72116bbbca9 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -279,6 +279,7 @@ print OUT <<EOF;
   font-alias,
   font-util,
   gccmakedep,
+  imake,
   libpciaccess,
   libpthread-stubs,
   libxcvt,
@@ -302,6 +303,7 @@ self: with self; {
   inherit
     bdftopcf
     gccmakedep
+    imake
     libpciaccess
     libxcvt
     lndir
diff --git a/pkgs/servers/x11/xorg/imake-cc-wrapper-uberhack.patch b/pkgs/servers/x11/xorg/imake-cc-wrapper-uberhack.patch
deleted file mode 100644
index fe079eeb42a7..000000000000
--- a/pkgs/servers/x11/xorg/imake-cc-wrapper-uberhack.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/imake.c b/imake.c
-index c20cd4a..ec2589b 100644
---- a/imake.c
-+++ b/imake.c
-@@ -959,7 +959,7 @@ get_libc_version(FILE *inFile)
- {
-   char aout[4096], *tmpdir;
-   FILE *fp;
--  const char *format = "%s -o %s -x c -";
-+  const char *format = "f=$(mktemp imakeXXXXXX.c); cat > $f; %s $f -o %s";
-   char *cc;
-   int len;
-   char *command;
diff --git a/pkgs/servers/x11/xorg/imake-setup-hook.sh b/pkgs/servers/x11/xorg/imake-setup-hook.sh
deleted file mode 100644
index 351ffab34d0f..000000000000
--- a/pkgs/servers/x11/xorg/imake-setup-hook.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-export IMAKECPP="@tradcpp@/bin/tradcpp"
-
-imakeConfigurePhase() {
-    runHook preConfigure
-
-    echoCmd 'configuring with imake'
-
-    if [ -z "${imakefile:-}" -a ! -e Imakefile ]; then
-        echo "no Imakefile, doing nothing"
-    else
-        xmkmf -a
-    fi
-
-    runHook postConfigure
-}
-
-if [ -z "${dontUseImakeConfigure-}" -a -z "${configurePhase-}" ]; then
-    configurePhase=imakeConfigurePhase
-fi
diff --git a/pkgs/servers/x11/xorg/imake.patch b/pkgs/servers/x11/xorg/imake.patch
deleted file mode 100644
index e8ce66cdee00..000000000000
--- a/pkgs/servers/x11/xorg/imake.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-Disable imake autodetection for:
-- LinuxDistribution to avoid injection of /usr paths
-- gcc to avoid use uf /usr/bin/gcc
-
-https://github.com/NixOS/nixpkgs/issues/135337
---- a/imake.c
-+++ b/imake.c
-@@ -1065,6 +1065,7 @@ get_distrib(FILE *inFile)
-   fprintf (inFile, "%s\n", "#define LinuxWare       11");
-   fprintf (inFile, "%s\n", "#define LinuxYggdrasil  12");
- 
-+#if 0 /* disable system autodetection. Fall through to LinuxUnknown. */
- # ifdef CROSSCOMPILE
-   if (CrossCompiling) {
-       fprintf (inFile, "%s\n",
-@@ -1090,6 +1091,7 @@ get_distrib(FILE *inFile)
-      * at the content of /etc/debian_version */
-     return;
-   }
-+#endif
-   /* what's the definitive way to tell what any particular distribution is? */
- 
-   fprintf (inFile, "%s\n", "#define DefaultLinuxDistribution LinuxUnknown");
-@@ -1337,6 +1339,7 @@ get_gcc_version(FILE *inFile, char *name)
- static boolean
- get_gcc(char *cmd)
- {
-+#if 0 /* disable gcc autodetection. Fall through to explicitly set. */
-   struct stat sb;
-     static const char* gcc_path[] = {
- #if defined(linux) || \
-@@ -1385,6 +1388,9 @@ get_gcc(char *cmd)
- 	}
-       }
-     return FALSE;
-+#endif
-+    strcpy (cmd, IMAKE_COMPILETIME_CPP);
-+    return TRUE;
- }
- 
- #ifdef CROSSCOMPILE
diff --git a/pkgs/servers/x11/xorg/imake.sh b/pkgs/servers/x11/xorg/imake.sh
deleted file mode 100644
index 4ab5e2ae160b..000000000000
--- a/pkgs/servers/x11/xorg/imake.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-preInstall() {
-    mkdir -p $out/lib/X11/config
-    ln -s $xorgcffiles/lib/X11/config/* $out/lib/X11/config
-    #touch $out/lib/X11/config/host.def # !!! hack
-    #touch $out/lib/X11/config/date.def # !!! hack
-}
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 8579de2a9bf1..133cfc30081e 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -149,29 +149,6 @@ self: super:
   iceauth = addMainProgram super.iceauth { };
   ico = addMainProgram super.ico { };
 
-  imake = super.imake.overrideAttrs (attrs: {
-    inherit (xorg) xorgcffiles;
-    x11BuildHook = ./imake.sh;
-    patches = [
-      ./imake.patch
-      ./imake-cc-wrapper-uberhack.patch
-    ];
-    setupHook = ./imake-setup-hook.sh;
-    CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${
-      if stdenv.hostPlatform.isDarwin then "${tradcpp}/bin/cpp" else "gcc"
-    }\"'";
-
-    configureFlags = attrs.configureFlags or [ ] ++ [
-      "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
-    ];
-
-    inherit tradcpp;
-
-    meta = attrs.meta // {
-      mainProgram = "imake";
-    };
-  });
-
   mkfontdir = xorg.mkfontscale;
 
   libxcb = super.libxcb.overrideAttrs (attrs: {
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index ae6dca81a76b..11da6ec0fdc5 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -198,5 +198,4 @@ mirror://xorg/individual/lib/libXxf86dga-1.1.6.tar.xz
 mirror://xorg/individual/lib/libXxf86misc-1.0.4.tar.bz2
 mirror://xorg/individual/lib/libXxf86vm-1.1.6.tar.xz
 mirror://xorg/individual/lib/xcb-util-cursor-0.1.5.tar.xz
-mirror://xorg/individual/util/imake-1.0.10.tar.xz
 mirror://xorg/individual/xserver/xorg-server-21.1.16.tar.xz
