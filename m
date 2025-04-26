From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] xorg-cf-files: refactor, move to pkgs/by-name and rename from xorg.xorgcffiles
Date: Sat, 26 Apr 2025 22:50:37 +0000
Message-ID: <402162.patch.d433b971a3f2@nixpkgs.nixlore.dev>
In-Reply-To: <402162@nixpkgs.nixlore.dev>
References: <402162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402162/commits/d433b971a3f22959782a17a4cea7969752ecef45
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-cf-files/package.nix     | 46 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 33 +------------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           |  6 ---
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 50 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/xo/xorg-cf-files/package.nix

diff --git a/pkgs/by-name/xo/xorg-cf-files/package.nix b/pkgs/by-name/xo/xorg-cf-files/package.nix
new file mode 100644
index 000000000000..5e3ddefd8aa8
--- /dev/null
+++ b/pkgs/by-name/xo/xorg-cf-files/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  writeScript,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorg-cf-files";
+  version = "1.0.8";
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/util/xorg-cf-files-${finalAttrs.version}.tar.xz";
+    hash = "sha256-dAiVXe/Pqw9E0b7dTsDCDbYZFJF60Xv8Hxyb9WrMF7k=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace $out/lib/X11/config/darwin.cf --replace "/usr/bin/" ""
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
+    description = "Xorg imake configuration files";
+    homepage = "https://gitlab.freedesktop.org/xorg/util/cf";
+    license = with lib.licenses; [
+      icu
+      x11
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 8e7424bffd78..f84a158a2c6f 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -14,6 +14,7 @@
   xbitmaps,
   xcb-proto,
   xkeyboard-config,
+  xorg-cf-files,
 }:
 
 self: with self; {
@@ -33,6 +34,7 @@ self: with self; {
   utilmacros = util-macros;
   xcbproto = xcb-proto;
   xkeyboardconfig = xkeyboard-config;
+  xorgcffiles = xorg-cf-files;
 
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   appres = callPackage (
@@ -7605,37 +7607,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  xorgcffiles = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "xorg-cf-files";
-      version = "1.0.8";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/util/xorg-cf-files-1.0.8.tar.xz";
-        sha256 = "1f8primgb6qw3zy7plbsj4a1kdhdqb04xpdys520zaygxxfra23l";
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
   xorgdocs = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 6c3bae5c35ee..ae5b6b23e9ce 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -278,6 +278,7 @@ print OUT <<EOF;
   xbitmaps,
   xcb-proto,
   xkeyboard-config,
+  xorg-cf-files,
 }:
 
 self: with self; {
@@ -297,6 +298,7 @@ self: with self; {
   utilmacros = util-macros;
   xcbproto = xcb-proto;
   xkeyboardconfig = xkeyboard-config;
+  xorgcffiles = xorg-cf-files;
 
 EOF
 
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index d705b23bac76..5cf12ec42847 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1414,12 +1414,6 @@ self: super:
   xmodmap = addMainProgram super.xmodmap { };
   xmore = addMainProgram super.xmore { };
 
-  xorgcffiles = super.xorgcffiles.overrideAttrs (attrs: {
-    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace $out/lib/X11/config/darwin.cf --replace "/usr/bin/" ""
-    '';
-  });
-
   xorgdocs = super.xorgdocs.overrideAttrs (attrs: {
     # This makes the man pages discoverable by the default man,
     # since it looks for packages in $PATH
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index b2cbd47dabd4..b8d2a2e2fc82 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -205,5 +205,4 @@ mirror://xorg/individual/proto/xorgproto-2024.1.tar.xz
 mirror://xorg/individual/util/bdftopcf-1.1.2.tar.xz
 mirror://xorg/individual/util/imake-1.0.10.tar.xz
 mirror://xorg/individual/util/lndir-1.0.5.tar.xz
-mirror://xorg/individual/util/xorg-cf-files-1.0.8.tar.xz
 mirror://xorg/individual/xserver/xorg-server-21.1.16.tar.xz
