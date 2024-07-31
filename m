From: "Erik" <asd@asd.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixfmt
Date: Wed, 31 Jul 2024 09:13:10 +0000
Message-ID: <331233.patch.bbd2bcc2e3b0@nixpkgs.nixlore.dev>
In-Reply-To: <331233@nixpkgs.nixlore.dev>
References: <331233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331233/commits/bbd2bcc2e3b0cb607d9bd4e00723bc8bc9d008c6
X-GitHub-Login: erik-sundin-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-ftlabs/package.nix | 65 ++++++------------------
 1 file changed, 15 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/pi/picom-ftlabs/package.nix b/pkgs/by-name/pi/picom-ftlabs/package.nix
index f92f4a4dfbcc..c98d7fe4d55a 100644
--- a/pkgs/by-name/pi/picom-ftlabs/package.nix
+++ b/pkgs/by-name/pi/picom-ftlabs/package.nix
@@ -1,36 +1,8 @@
-{
-  asciidoc,
-  dbus,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  fetchFromGitHub,
-  lib,
-  libconfig,
-  libdrm,
-  libev,
-  libGL,
-  libepoxy,
-  libX11,
-  libxcb,
-  libxdg_basedir,
-  libXext,
-  libxml2,
-  libxslt,
-  makeWrapper,
-  meson,
-  ninja,
-  pcre2,
-  pixman,
-  pkg-config,
-  stdenv,
-  uthash,
-  xcbutil,
-  xcbutilimage,
-  xcbutilrenderutil,
-  xorgproto,
-  xwininfo,
-  withDebug ? false,
-}:
+{ asciidoc, dbus, docbook_xml_dtd_45, docbook_xsl, fetchFromGitHub, lib
+, libconfig, libdrm, libev, libGL, libepoxy, libX11, libxcb, libxdg_basedir
+, libXext, libxml2, libxslt, makeWrapper, meson, ninja, pcre2, pixman
+, pkg-config, stdenv, uthash, xcbutil, xcbutilimage, xcbutilrenderutil
+, xorgproto, xwininfo, withDebug ? false, }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "picom-ftlabs";
   version = "df4c6a3"; # Example date for the version
@@ -77,28 +49,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Use "debugoptimized" instead of "debug" so perhaps picom works better in
   # normal usage too, not just temporary debugging.
-  mesonBuildType =
-    if withDebug
-    then "debugoptimized"
-    else "release";
+  mesonBuildType = if withDebug then "debugoptimized" else "release";
   dontStrip = withDebug;
 
-  mesonFlags = [
-    "-Dwith_docs=true"
-  ];
+  mesonFlags = [ "-Dwith_docs=true" ];
 
-  installFlags = ["PREFIX=$(out)"];
+  installFlags = [ "PREFIX=$(out)" ];
 
   # In debug mode, also copy src directory to store. If you then run `gdb picom`
   # in the bin directory of picom store path, gdb finds the source files.
-  postInstall =
-    ''
-      wrapProgram $out/bin/picom-trans \
-        --prefix PATH : ${lib.makeBinPath [xwininfo]}
-    ''
-    + lib.optionalString withDebug ''
-      cp -r ../src $out/
-    '';
+  postInstall = ''
+    wrapProgram $out/bin/picom-trans \
+      --prefix PATH : ${lib.makeBinPath [ xwininfo ]}
+  '' + lib.optionalString withDebug ''
+    cp -r ../src $out/
+  '';
 
   meta = with lib; {
     description = "Fork of picom";
@@ -111,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.mit;
     homepage = "https://github.com/FT-labs/picom";
-    maintainers = with maintainers; [eriksundin];
+    maintainers = with maintainers; [ eriksundin ];
     platforms = platforms.linux;
     mainProgram = "picom";
   };
