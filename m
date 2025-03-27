From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] gnunet: format with nixfmt
Date: Thu, 27 Mar 2025 10:59:22 +0000
Message-ID: <393685.patch.7f6d73d99d77@nixpkgs.nixlore.dev>
In-Reply-To: <393685@nixpkgs.nixlore.dev>
References: <393685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393685/commits/7f6d73d99d7751bc787f4a2924cbf618e7762300
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/gnunet/default.nix         | 68 ++++++++++++++++---
 1 file changed, 59 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
index 2b17b94764d1..197dd3458b40 100644
--- a/pkgs/applications/networking/p2p/gnunet/default.nix
+++ b/pkgs/applications/networking/p2p/gnunet/default.nix
@@ -1,9 +1,36 @@
-{ lib, stdenv, fetchurl, adns, curl, gettext, gmp, gnutls, libextractor
-, libgcrypt, libgnurl, libidn, libmicrohttpd, libtool, libunistring
-, makeWrapper, ncurses, pkg-config, libxml2, sqlite, zlib
-, libpulseaudio, libopus, libogg, jansson, libsodium, meson, ninja
+{
+  lib,
+  stdenv,
+  fetchurl,
+  adns,
+  curl,
+  gettext,
+  gmp,
+  gnutls,
+  libextractor,
+  libgcrypt,
+  libgnurl,
+  libidn,
+  libmicrohttpd,
+  libtool,
+  libunistring,
+  makeWrapper,
+  ncurses,
+  pkg-config,
+  libxml2,
+  sqlite,
+  zlib,
+  libpulseaudio,
+  libopus,
+  libogg,
+  jansson,
+  libsodium,
+  meson,
+  ninja,
 
-, postgresqlSupport ? true, libpq }:
+  postgresqlSupport ? true,
+  libpq,
+}:
 
 stdenv.mkDerivation rec {
   pname = "gnunet";
@@ -16,11 +43,34 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ pkg-config libtool makeWrapper meson ninja ];
+  nativeBuildInputs = [
+    pkg-config
+    libtool
+    makeWrapper
+    meson
+    ninja
+  ];
   buildInputs = [
-    adns curl gmp gnutls libextractor libgcrypt libgnurl libidn
-    libmicrohttpd libunistring libxml2 ncurses gettext libsodium
-    sqlite zlib libpulseaudio libopus libogg jansson
+    adns
+    curl
+    gmp
+    gnutls
+    libextractor
+    libgcrypt
+    libgnurl
+    libidn
+    libmicrohttpd
+    libunistring
+    libxml2
+    ncurses
+    gettext
+    libsodium
+    sqlite
+    zlib
+    libpulseaudio
+    libopus
+    libogg
+    jansson
   ] ++ lib.optional postgresqlSupport libpq;
 
   preConfigure = ''
