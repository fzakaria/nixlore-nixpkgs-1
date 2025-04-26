From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lndir: refactor and move to pkgs/by-name from xorg namespace
Date: Sat, 26 Apr 2025 18:53:45 +0000
Message-ID: <402102.patch.ece7be485799@nixpkgs.nixlore.dev>
In-Reply-To: <402102@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102/commits/ece7be485799023dddd1f413e5ef34c1a1ecd139
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lndir/package.nix             | 59 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 34 +----------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           | 19 ------
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 63 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ln/lndir/package.nix

diff --git a/pkgs/by-name/ln/lndir/package.nix b/pkgs/by-name/ln/lndir/package.nix
new file mode 100644
index 000000000000..9e18819a4947
--- /dev/null
+++ b/pkgs/by-name/ln/lndir/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  updateAutotoolsGnuConfigScriptsHook,
+  writeScript,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lndir";
+  version = "1.0.5";
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/util/lndir-${finalAttrs.version}.tar.xz";
+    hash = "sha256-O2VXelV1zOCVZk9UkhZKlpQYAP5ikKEjcx1H8+cQTds=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+
+  preConfigure = ''
+    # removes dependency on xorgproto
+    # from commit 466f1d85d21f79237123d74598a3d7f073513685
+    # also fix build due to missing import of unistd.h
+    export XPROTO_CFLAGS=" "
+    export XPROTO_LIBS=" "
+    substituteInPlace lndir.c \
+      --replace-fail '<X11/Xos.h>' "<unistd.h>" \
+      --replace-fail '#include <X11/Xfuncproto.h>' "" \
+      --replace-fail '_X_ATTRIBUTE_PRINTF(1,2)' '__attribute__((__format__(__printf__,1,2)))' \
+      --replace-fail '_X_ATTRIBUTE_PRINTF(2,3)' '__attribute__((__format__(__printf__,2,3)))' \
+      --replace-fail '_X_NORETURN' '__attribute__((noreturn))'
+
+    # supposed to make lndir it work on directories with st_nlink set to 1 (such as on btrfs).
+    # from commit 26164c05c5a227462e8f076db6018a4c55fa1412
+    substituteInPlace lndir.c \
+      --replace-fail 'n_dirs--;' ""
+  '';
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
+    description = "Create a shadow directory of symbolic links to another directory tree";
+    homepage = "https://gitlab.freedesktop.org/xorg/util/lndir";
+    license = lib.licenses.mitOpenGroup;
+    mainProgram = "lndir";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index b14b319e7d4f..ba51e3bbd45f 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -7,6 +7,7 @@
   libpciaccess,
   libpthread-stubs,
   libxcvt,
+  lndir,
   luit,
   makedepend,
   pixman,
@@ -27,6 +28,7 @@ self: with self; {
     gccmakedep
     libpciaccess
     libxcvt
+    lndir
     luit
     makedepend
     pixman
@@ -3407,38 +3409,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  lndir = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      xorgproto,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "lndir";
-      version = "1.0.5";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/util/lndir-1.0.5.tar.xz";
-        sha256 = "1nsd23kz6iqxfcis3432zq01i54n98b94m2gcsay1k3mamx5fr9v";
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
   mkfontscale = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index f89ea6a648d6..1367a000c954 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -281,6 +281,7 @@ print OUT <<EOF;
   libpciaccess,
   libpthread-stubs,
   libxcvt,
+  lndir,
   luit,
   makedepend,
   pixman,
@@ -301,6 +302,7 @@ self: with self; {
     gccmakedep
     libpciaccess
     libxcvt
+    lndir
     luit
     makedepend
     pixman
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 61349a20b3b2..5593c179fbb9 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1214,25 +1214,6 @@ self: super:
     ];
   });
 
-  lndir = super.lndir.overrideAttrs (attrs: {
-    buildInputs = [ ];
-    nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
-    preConfigure = ''
-      export XPROTO_CFLAGS=" "
-      export XPROTO_LIBS=" "
-      substituteInPlace lndir.c \
-        --replace '<X11/Xos.h>' '<string.h>' \
-        --replace '<X11/Xfuncproto.h>' '<unistd.h>' \
-        --replace '_X_ATTRIBUTE_PRINTF(1,2)' '__attribute__((__format__(__printf__,1,2)))' \
-        --replace '_X_ATTRIBUTE_PRINTF(2,3)' '__attribute__((__format__(__printf__,2,3)))' \
-        --replace '_X_NORETURN' '__attribute__((noreturn))' \
-        --replace 'n_dirs--;' ""
-    '';
-    meta = attrs.meta // {
-      mainProgram = "lndir";
-    };
-  });
-
   twm = super.twm.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [
       bison
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index ec7197f1404f..e5a23018121a 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -200,5 +200,4 @@ mirror://xorg/individual/lib/libXxf86vm-1.1.6.tar.xz
 mirror://xorg/individual/lib/xcb-util-cursor-0.1.5.tar.xz
 mirror://xorg/individual/util/bdftopcf-1.1.2.tar.xz
 mirror://xorg/individual/util/imake-1.0.10.tar.xz
-mirror://xorg/individual/util/lndir-1.0.5.tar.xz
 mirror://xorg/individual/xserver/xorg-server-21.1.16.tar.xz
