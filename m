From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lash: drop
Date: Sat, 07 Jun 2025 03:40:16 +0000
Message-ID: <414634.patch.a6b685fb3ab7@nixpkgs.nixlore.dev>
In-Reply-To: <414634@nixpkgs.nixlore.dev>
References: <414634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414634/commits/a6b685fb3ab74fb3a168209e133688de0f63c536
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lash/gcc-47.patch | 11 ------
 pkgs/by-name/la/lash/package.nix  | 62 -------------------------------
 pkgs/by-name/la/lash/socket.patch | 16 --------
 pkgs/top-level/aliases.nix        |  1 +
 4 files changed, 1 insertion(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/la/lash/gcc-47.patch
 delete mode 100644 pkgs/by-name/la/lash/package.nix
 delete mode 100644 pkgs/by-name/la/lash/socket.patch

diff --git a/pkgs/by-name/la/lash/gcc-47.patch b/pkgs/by-name/la/lash/gcc-47.patch
deleted file mode 100644
index 774add431fab..000000000000
--- a/pkgs/by-name/la/lash/gcc-47.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -rupN liblash/lash.c lash-0.5.4/liblash/lash.c
---- a/liblash/lash.c	2007-03-09 10:34:40.000000000 -0500
-+++ b/liblash/lash.c	2012-07-22 18:17:46.003963521 -0400
-@@ -22,6 +22,7 @@
- #include <string.h>
- #include <strings.h>
- #include <pthread.h>
-+#include <sys/resource.h>
- #include <sys/types.h>
- #include <sys/wait.h>
- #include <sys/socket.h>
diff --git a/pkgs/by-name/la/lash/package.nix b/pkgs/by-name/la/lash/package.nix
deleted file mode 100644
index c3ec6476b2a4..000000000000
--- a/pkgs/by-name/la/lash/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  alsa-lib,
-  gtk2,
-  libjack2,
-  libuuid,
-  libxml2,
-  makeWrapper,
-  pkg-config,
-  readline,
-}:
-
-assert libuuid != null;
-
-stdenv.mkDerivation rec {
-  pname = "lash";
-  version = "0.5.4";
-
-  src = fetchurl {
-    url = "mirror://savannah/lash/${pname}-${version}.tar.gz";
-    sha256 = "05kc4brcx8mncai0rj2gz4s4bsrsy9q8xlnaddf75i0m8jl7snhh";
-  };
-
-  # http://permalink.gmane.org/gmane.linux.redhat.fedora.extras.cvs/822346
-  patches = [
-    ./socket.patch
-    ./gcc-47.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-  buildInputs = [
-    alsa-lib
-    gtk2
-    libjack2
-    libxml2
-    readline
-  ];
-  propagatedBuildInputs = [ libuuid ];
-  NIX_LDFLAGS = "-lm -lpthread -luuid";
-
-  postInstall = ''
-    for i in lash_control lash_panel
-      do wrapProgram "$out/bin/$i" --prefix LD_LIBRARY_PATH ":" "${libuuid}/lib"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Linux Audio Session Handler";
-    longDescription = ''
-      Session management system for GNU/Linux audio applications.
-    '';
-    homepage = "https://www.nongnu.org/lash";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/la/lash/socket.patch b/pkgs/by-name/la/lash/socket.patch
deleted file mode 100644
index c28259214443..000000000000
--- a/pkgs/by-name/la/lash/socket.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Via http://bugs.gentoo.org/show_bug.cgi?id=229603
-
---- lash-0.5.4/liblash/socket.c	2008-06-26 15:20:44.227064193 +0200
-+++ lash-0.5.4/liblash/socket.c	2008-06-26 15:21:18.245063129 +0200
-@@ -20,6 +20,11 @@ 
- 
- #define _POSIX_SOURCE /* addrinfo */
- 
-+#ifdef LASH_BUILD
-+#define _GNU_SOURCE
-+#include "config.h"
-+#endif /* LASH_BUILD */
-+
- #include <stdint.h>
- #include <sys/types.h>
- #include <sys/socket.h>
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 096df1a9a019..7f93a1e317f8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -978,6 +978,7 @@ mapAliases {
 
   l3afpad = throw "'l3afpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-09-14
   larynx = piper-tts; # Added 2023-05-09
+  lash = throw "'lash' has been removed due to lack of maintenance upstream."; # Added 2025-06-07
   LASzip = laszip; # Added 2024-06-12
   LASzip2 = laszip_2; # Added 2024-06-12
   latencytop = throw "'latencytop' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
