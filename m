From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.luit: refactor & migrate to pkgs/by-name
Date: Sat, 26 Oct 2024 17:27:32 +0000
Message-ID: <351492.patch.ffe2c415a7b3@nixpkgs.nixlore.dev>
In-Reply-To: <351492@nixpkgs.nixlore.dev>
References: <351492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351492/commits/ffe2c415a7b3c3463287cef7e9f293b49c5aa7d8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luit/package.nix              | 50 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 27 +++-------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  7 ++-
 pkgs/servers/x11/xorg/overrides.nix           |  9 ----
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 pkgs/servers/x11/xorg/update.py               | 19 +------
 6 files changed, 63 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/lu/luit/package.nix

diff --git a/pkgs/by-name/lu/luit/package.nix b/pkgs/by-name/lu/luit/package.nix
new file mode 100644
index 000000000000..8be9df590ad7
--- /dev/null
+++ b/pkgs/by-name/lu/luit/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  writeScript,
+  pkg-config,
+  fetchurl,
+  libiconv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luit";
+  version = "20240910";
+
+  src = fetchurl {
+    url = "https://invisible-mirror.net/archives/luit/luit-${finalAttrs.version}.tgz";
+    hash = "sha256-oV1/y/wlrhRT1hrsI/9roEFF1ue3s7AHHrXP2jo6SdU=";
+  };
+  hardeningDisable = [
+    "bindnow"
+    "relro"
+  ];
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libiconv ];
+
+  passthru.updateScript = writeScript "update-luit" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts
+
+    version="$(list-directory-versions --pname luit | sort | tail -n1)"
+
+    update-source-version luit "$version"
+  '';
+
+  meta = {
+    description = "Filter between an arbitrary application and a UTF-8 terminal emulator converting the output and input between the locale's encoding and UTF-8";
+    homepage = "https://invisible-island.net/luit/";
+    # the website says it is licensed MIT-X11, but there are multiple licenses contained in the tarball
+    license = with lib.licenses; [
+      # some of them are supposed to be MIT-X11, but don't have the X11 specific section in their license
+      # MIT-X11 without the section is just MIT
+      mit
+      x11
+      # 2 files are gpl3+
+      gpl3Plus
+    ];
+    mainProgram = "luit";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index e25f09c5f077..c373ab096a4e 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1,9 +1,14 @@
 # THIS IS A GENERATED FILE.  DO NOT EDIT!
-{ lib, pixman }:
+{
+  lib,
+  pixman,
+  luit,
+}:
 
 self: with self; {
 
   inherit pixman;
+  inherit luit;
 
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   appres = callPackage ({ stdenv, pkg-config, fetchurl, libX11, xorgproto, libXt, testers }: stdenv.mkDerivation (finalAttrs: {
@@ -1915,26 +1920,6 @@ self: with self; {
     };
   })) {};
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  luit = callPackage ({ stdenv, pkg-config, fetchurl, testers }: stdenv.mkDerivation (finalAttrs: {
-    pname = "luit";
-    version = "20240910";
-    builder = ./builder.sh;
-    src = fetchurl {
-      url = "https://invisible-mirror.net/archives/luit/luit-20240910.tgz";
-      sha256 = "1ma978xdmkxm3q3v1cxpwzb4ahd0dgzj7v0ssr9i9bi5zk5pypd1";
-    };
-    hardeningDisable = [ "bindnow" "relro" ];
-    strictDeps = true;
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ ];
-    passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    meta = {
-      pkgConfigModules = [ ];
-      platforms = lib.platforms.unix;
-    };
-  })) {};
-
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   makedepend = callPackage ({ stdenv, pkg-config, fetchurl, testers }: stdenv.mkDerivation (finalAttrs: {
     pname = "makedepend";
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index d0f88c4dfdbc..f2bf06b61737 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -258,11 +258,16 @@ open OUT, ">default.nix";
 print OUT "";
 print OUT <<EOF;
 # THIS IS A GENERATED FILE.  DO NOT EDIT!
-{ lib, pixman }:
+{
+  lib,
+  pixman,
+  luit,
+}:
 
 self: with self; {
 
   inherit pixman;
+  inherit luit;
 
 EOF
 
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 128bd2d76ba3..9ef82f39735a 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -268,15 +268,6 @@ self: super:
     outputs = [ "out" "dev" "devdoc" ];
   });
 
-  luit = super.luit.overrideAttrs (attrs: {
-    # See https://bugs.freedesktop.org/show_bug.cgi?id=47792
-    # Once the bug is fixed upstream, this can be removed.
-    configureFlags = [ "--disable-selective-werror" ];
-
-    buildInputs = attrs.buildInputs ++ [libiconv];
-    meta = attrs.meta // { mainProgram = "luit"; };
-  });
-
   libICE = super.libICE.overrideAttrs (attrs: {
     outputs = [ "out" "dev" "doc" ];
   });
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index 3e77aa833ec9..0733f16f6b27 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -1,4 +1,3 @@
-https://invisible-mirror.net/archives/luit/luit-20240910.tgz
 mirror://xorg/individual/xcb/libpthread-stubs-0.5.tar.xz
 mirror://xorg/individual/xcb/xcb-util-0.4.1.tar.xz
 mirror://xorg/individual/xcb/xcb-util-errors-1.0.1.tar.xz
diff --git a/pkgs/servers/x11/xorg/update.py b/pkgs/servers/x11/xorg/update.py
index 6928837c76fa..63aaf885b5b4 100755
--- a/pkgs/servers/x11/xorg/update.py
+++ b/pkgs/servers/x11/xorg/update.py
@@ -48,23 +48,6 @@ for component in [
         entry[0].append(version.parse(ver))
         entry[1][ver] = f"{mirror}{component}/{href}"
 
-# luit
-lurl = "https://invisible-mirror.net/archives/luit/"
-r = requests.get(lurl)
-soup = BeautifulSoup(r.text, "html.parser")
-for a in soup.find_all("a"):
-    href = a["href"]
-
-    if not href.endswith(".tgz"):
-        continue
-
-    pname, rem = href.rsplit("-", 1)
-    ver, _ = rem.rsplit(".", 1)
-
-    entry = allversions.setdefault(f"{lurl}{pname}", ([], {}))
-    entry[0].append(version.parse(ver))
-    entry[1][ver] = f"{lurl}{href}"
-
 print("Finding updated versions...")
 
 with open("./tarballs.list") as f:
@@ -76,7 +59,7 @@ changes_text = []
 for line in lines_tarballs:
     line = line.rstrip("\n")
 
-    if any(line.startswith(frag) for frag in [mirror, lurl]):
+    if line.startswith(mirror):
         pname, rem = line.rsplit("-", 1)
         if line.startswith(mirror):
             ver, _, _ = rem.rsplit(".", 2)
