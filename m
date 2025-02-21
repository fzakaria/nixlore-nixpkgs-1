From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xterm: format with nixfmt-rfc-style
Date: Fri, 21 Feb 2025 19:49:13 +0000
Message-ID: <384027.patch.5e7dcb62a49a@nixpkgs.nixlore.dev>
In-Reply-To: <384027@nixpkgs.nixlore.dev>
References: <384027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384027/commits/5e7dcb62a49a0a2ec924e4b563656a263056b8dc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xt/xterm/package.nix | 39 ++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index b3ceeac4b34b..3949538776d7 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -1,6 +1,17 @@
-{ lib, stdenv, fetchurl, xorg, ncurses, freetype, fontconfig
-, pkg-config, makeWrapper, nixosTests, gitUpdater
-, enableDecLocator ? true }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  xorg,
+  ncurses,
+  freetype,
+  fontconfig,
+  pkg-config,
+  makeWrapper,
+  nixosTests,
+  gitUpdater,
+  enableDecLocator ? true,
+}:
 
 stdenv.mkDerivation rec {
   pname = "xterm";
@@ -18,7 +29,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ makeWrapper pkg-config fontconfig ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    fontconfig
+  ];
 
   buildInputs = [
     xorg.libXaw
@@ -48,13 +63,15 @@ stdenv.mkDerivation rec {
     "--with-app-defaults=$(out)/lib/X11/app-defaults"
   ] ++ lib.optional enableDecLocator "--enable-dec-locator";
 
-  env = {
-    # Work around broken "plink.sh".
-    NIX_LDFLAGS = "-lXmu -lXt -lICE -lX11 -lfontconfig";
-  } // lib.optionalAttrs stdenv.hostPlatform.isMusl {
-    # Various symbols missing without this define: TAB3, NLDLY, CRDLY, BSDLY, FFDLY, CBAUD
-    NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
-  };
+  env =
+    {
+      # Work around broken "plink.sh".
+      NIX_LDFLAGS = "-lXmu -lXt -lICE -lX11 -lfontconfig";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isMusl {
+      # Various symbols missing without this define: TAB3, NLDLY, CRDLY, BSDLY, FFDLY, CBAUD
+      NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
+    };
 
   # Hack to get xterm built with the feature of releasing a possible setgid of 'utmp',
   # decided by the sysadmin to allow the xterm reporting to /var/run/utmp
