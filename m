From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] epic: run nixfmt
Date: Fri, 18 Oct 2024 13:09:00 +0000
Message-ID: <349535.patch.c51b9a630fdf@nixpkgs.nixlore.dev>
In-Reply-To: <349535@nixpkgs.nixlore.dev>
References: <349535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349535/commits/c51b9a630fdf8451dd1cb741b0a75a62ac2d0e24
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/epic5/default.nix          | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/irc/epic5/default.nix b/pkgs/applications/networking/irc/epic5/default.nix
index c3a10cc39e9d..349ae8c0c834 100644
--- a/pkgs/applications/networking/irc/epic5/default.nix
+++ b/pkgs/applications/networking/irc/epic5/default.nix
@@ -1,4 +1,15 @@
-{ lib, stdenv, fetchurl, openssl, ncurses, libiconv, tcl, coreutils, fetchpatch, libxcrypt }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  ncurses,
+  libiconv,
+  tcl,
+  coreutils,
+  fetchpatch,
+  libxcrypt,
+}:
 
 stdenv.mkDerivation rec {
   pname = "epic5";
@@ -10,8 +21,16 @@ stdenv.mkDerivation rec {
   };
 
   # Darwin needs libiconv, tcl; while Linux build don't
-  buildInputs = [ openssl ncurses libxcrypt ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv tcl ];
+  buildInputs =
+    [
+      openssl
+      ncurses
+      libxcrypt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      tcl
+    ];
 
   patches = [
     (fetchpatch {
@@ -20,7 +39,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  configureFlags = [ "--disable-debug" "--with-ipv6" ];
+  configureFlags = [
+    "--disable-debug"
+    "--with-ipv6"
+  ];
 
   postConfigure = ''
     substituteInPlace bsdinstall \
@@ -36,6 +58,3 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
   };
 }
-
-
-
