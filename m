From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] gnunet: sort dependencies
Date: Thu, 27 Mar 2025 10:59:23 +0000
Message-ID: <393685.patch.ff1b6ba3bcc4@nixpkgs.nixlore.dev>
In-Reply-To: <393685@nixpkgs.nixlore.dev>
References: <393685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393685/commits/ff1b6ba3bcc4917890536967a62459af81e311fd
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/gnunet/default.nix         | 41 +++++++++++--------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
index 197dd3458b40..0e0404e94716 100644
--- a/pkgs/applications/networking/p2p/gnunet/default.nix
+++ b/pkgs/applications/networking/p2p/gnunet/default.nix
@@ -2,31 +2,35 @@
   lib,
   stdenv,
   fetchurl,
+
+  # build-time deps
+  libtool,
+  makeWrapper,
+  meson,
+  ninja,
+  pkg-config,
+
+  # runtime deps
   adns,
   curl,
   gettext,
   gmp,
   gnutls,
+  jansson,
   libextractor,
   libgcrypt,
   libgnurl,
   libidn,
   libmicrohttpd,
-  libtool,
+  libogg,
+  libopus,
+  libpulseaudio,
+  libsodium,
   libunistring,
-  makeWrapper,
-  ncurses,
-  pkg-config,
   libxml2,
+  ncurses,
   sqlite,
   zlib,
-  libpulseaudio,
-  libopus,
-  libogg,
-  jansson,
-  libsodium,
-  meson,
-  ninja,
 
   postgresqlSupport ? true,
   libpq,
@@ -44,33 +48,34 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    pkg-config
     libtool
     makeWrapper
     meson
     ninja
+    pkg-config
   ];
+
   buildInputs = [
     adns
     curl
+    gettext
     gmp
     gnutls
+    jansson
     libextractor
     libgcrypt
     libgnurl
     libidn
     libmicrohttpd
+    libogg
+    libopus
+    libpulseaudio
+    libsodium
     libunistring
     libxml2
     ncurses
-    gettext
-    libsodium
     sqlite
     zlib
-    libpulseaudio
-    libopus
-    libogg
-    jansson
   ] ++ lib.optional postgresqlSupport libpq;
 
   preConfigure = ''
