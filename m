From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] xorg-docs: refactor, move to pkgs/by-name and rename from xorg.xorgdocs
Date: Sat, 26 Apr 2025 22:50:38 +0000
Message-ID: <402162.patch.38432206031e@nixpkgs.nixlore.dev>
In-Reply-To: <402162@nixpkgs.nixlore.dev>
References: <402162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402162/commits/38432206031eee79ab6fb9a8143914b4562e6895
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                              | 11 ++++
 pkgs/by-name/xo/xorg-docs/package.nix         | 65 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 33 +---------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           |  6 --
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 6 files changed, 80 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/xo/xorg-docs/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 2aa16bc0f305..b295ba15e0f8 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -232,6 +232,17 @@ lib.mapAttrs mkLicense (
       fullName = "Lawrence Berkeley National Labs BSD variant license";
     };
 
+    bsd3TheodoreTso = {
+      fullName = "BSD 3 Clause Theodore Tso Variant";
+      # TODO: if the license gets accepted to spdx then
+      #   add spdxId
+      # else
+      #   remove license
+      #   && replace all references with bsd3
+      # https://tools.spdx.org/app/license_requests/442/
+      # https://github.com/spdx/license-list-XML/issues/2702
+    };
+
     bsdAxisNoDisclaimerUnmodified = {
       fullName = "BSD-Axis without Warranty Disclaimer with Unmodified requirement";
       url = "https://scancode-licensedb.aboutcode.org/bsd-no-disclaimer-unmodified.html";
diff --git a/pkgs/by-name/xo/xorg-docs/package.nix b/pkgs/by-name/xo/xorg-docs/package.nix
new file mode 100644
index 000000000000..156286d4573f
--- /dev/null
+++ b/pkgs/by-name/xo/xorg-docs/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  writeScript,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorg-docs";
+  version = "1.7.3";
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/doc/xorg-docs-${finalAttrs.version}.tar.xz";
+    hash = "sha256-KKLy7rXZ/1i4WWH/Pte6qvH/oTLiqB+LK7l8tJm83e8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # This makes the man pages discoverable by the default man,
+  # since it looks for packages in $PATH
+  postInstall = "mkdir $out/bin";
+
+  passthru = {
+    updateScript = writeScript "update-${finalAttrs.pname}" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p common-updater-scripts
+      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+        --url https://xorg.freedesktop.org/releases/individual/doc/ \
+        | sort -V | tail -n1)"
+      update-source-version ${finalAttrs.pname} "$version"
+    '';
+  };
+
+  meta = {
+    description = "Documentation for the X Window System";
+    homepage = "https://gitlab.freedesktop.org/xorg/doc/xorg-docs";
+    license = with lib.licenses; [
+      # the project does not provide a top level license or copying file, so i scoured the wholec
+      # codebase (which is quite small fortunately) and to find all licenses.
+      # There is a licensing file at general/Licenses.xml.
+      mit
+      icu
+      x11
+      hpndSellVariant
+      hpnd
+      bsd3
+      bsdOriginalUC
+      bsd3TheodoreTso
+      bsd2
+      isc
+      sgi-b-20
+      # luxi font license is listed in general/Licenses.xml.
+      # However since threre is no font is in the repo, this license is not added here.
+      # There is a high chance that some of the other licenses are not used in xorg-docs either
+      # but there is no way to find out.
+
+      # repo contains the X logo which was converted from Xmu/DrawLogo.c, which is licensed under:
+      mitOpenGroup
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index f84a158a2c6f..0fc648329edf 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -15,6 +15,7 @@
   xcb-proto,
   xkeyboard-config,
   xorg-cf-files,
+  xorg-docs,
 }:
 
 self: with self; {
@@ -35,6 +36,7 @@ self: with self; {
   xcbproto = xcb-proto;
   xkeyboardconfig = xkeyboard-config;
   xorgcffiles = xorg-cf-files;
+  xorgdocs = xorg-docs;
 
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   appres = callPackage (
@@ -7607,37 +7609,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  xorgdocs = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "xorg-docs";
-      version = "1.7.3";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/doc/xorg-docs-1.7.3.tar.xz";
-        sha256 = "1vyxpjcv8z5r5f5iza726ahzzwdapbbkxzv1b6w5izyrnppg58i8";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [ ];
-      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      meta = {
-        pkgConfigModules = [ ];
-        platforms = lib.platforms.unix;
-      };
-    })
-  ) { };
-
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   xorgproto = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index ae5b6b23e9ce..74b1428b3e1e 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -279,6 +279,7 @@ print OUT <<EOF;
   xcb-proto,
   xkeyboard-config,
   xorg-cf-files,
+  xorg-docs,
 }:
 
 self: with self; {
@@ -299,6 +300,7 @@ self: with self; {
   xcbproto = xcb-proto;
   xkeyboardconfig = xkeyboard-config;
   xorgcffiles = xorg-cf-files;
+  xorgdocs = xorg-docs;
 
 EOF
 
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 5cf12ec42847..7d1a21ad6026 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1414,12 +1414,6 @@ self: super:
   xmodmap = addMainProgram super.xmodmap { };
   xmore = addMainProgram super.xmore { };
 
-  xorgdocs = super.xorgdocs.overrideAttrs (attrs: {
-    # This makes the man pages discoverable by the default man,
-    # since it looks for packages in $PATH
-    postInstall = "mkdir $out/bin";
-  });
-
   xpr = addMainProgram super.xpr { };
   xprop = addMainProgram super.xprop { };
 
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index b8d2a2e2fc82..d29d6b6066de 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -70,7 +70,6 @@ mirror://xorg/individual/app/xwd-1.0.9.tar.xz
 mirror://xorg/individual/app/xwininfo-1.1.6.tar.xz
 mirror://xorg/individual/app/xwud-1.0.7.tar.xz
 mirror://xorg/individual/data/xcursor-themes-1.0.7.tar.xz
-mirror://xorg/individual/doc/xorg-docs-1.7.3.tar.xz
 mirror://xorg/individual/doc/xorg-sgml-doctools-1.12.1.tar.xz
 mirror://xorg/individual/driver/xf86-input-evdev-2.11.0.tar.xz
 mirror://xorg/individual/driver/xf86-input-joystick-1.6.4.tar.xz
