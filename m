From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] green-pdfviewer: remove
Date: Wed, 04 Dec 2024 09:16:32 +0000
Message-ID: <361708.patch.bff1ad19f9dd@nixpkgs.nixlore.dev>
In-Reply-To: <361708@nixpkgs.nixlore.dev>
References: <361708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361708/commits/bff1ad19f9dd6094aadbd3ec9a2e8b546ae6a58b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/green-pdfviewer/default.nix          | 39 -------------
 .../misc/green-pdfviewer/gdk-libs.patch       | 55 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 4 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/misc/green-pdfviewer/default.nix
 delete mode 100644 pkgs/applications/misc/green-pdfviewer/gdk-libs.patch

diff --git a/pkgs/applications/misc/green-pdfviewer/default.nix b/pkgs/applications/misc/green-pdfviewer/default.nix
deleted file mode 100644
index 9c3c8c95872e..000000000000
--- a/pkgs/applications/misc/green-pdfviewer/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, poppler, pkg-config, gdk-pixbuf, SDL, gtk2 }:
-
-stdenv.mkDerivation {
-  pname = "green-pdfviewer";
-  version = "nightly-2014-04-22";
-
-  src = fetchFromGitHub {
-    owner = "schandinat";
-    repo = "green";
-    rev = "0b516aec17915d9742d8e505d2ed383a3bdcea61";
-    sha256 = "0d0lv33flhgsxhc77kfp2avdz5gvml04r8l1j95yjz2rr096lzlj";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ poppler gdk-pixbuf SDL gtk2 ];
-
-  patches = [
-    ./gdk-libs.patch
-  ];
-
-  buildPhase = ''
-    make PREFIX=$out
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/man1
-    make install PREFIX=$out MANDIR=$out/share
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/schandinat/green/";
-    description = "Viewer for PDF files, uses SDL and libpoppler";
-
-    platforms = platforms.unix;
-    license  = licenses.gpl3;
-    maintainers = [ ];
-    mainProgram = "green";
-  };
-}
diff --git a/pkgs/applications/misc/green-pdfviewer/gdk-libs.patch b/pkgs/applications/misc/green-pdfviewer/gdk-libs.patch
deleted file mode 100644
index cfcab32aac99..000000000000
--- a/pkgs/applications/misc/green-pdfviewer/gdk-libs.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-Common subdirectories: green.old/debian and green.new/debian
-diff -u green.old/green.h green.new/green.h
---- green.old/green.h	2016-06-12 18:11:56.779434416 -0700
-+++ green.new/green.h	2016-06-12 18:14:38.830557379 -0700
-@@ -19,7 +19,14 @@
- 
- 
- #include <stdbool.h>
--#include "glib/poppler.h"
-+#include "poppler.h"
-+#include "gdk-pixbuf/gdk-pixbuf.h"
-+#include "gdk-pixbuf/gdk-pixbuf-core.h"
-+#include "gdk-pixbuf/gdk-pixbuf-features.h"
-+#include "gdk-pixbuf/gdk-pixbuf-enum-types.h"
-+ 
-+ #define GREEN_FULLSCREEN	0x0001
-+ 
- 
- 
- #define GREEN_FULLSCREEN	0x0001
-diff -u green.old/Makefile green.new/Makefile
---- green.old/Makefile	2016-06-12 18:11:56.779434416 -0700
-+++ green.new/Makefile	2016-06-12 18:13:09.591974048 -0700
-@@ -17,6 +17,12 @@
- SDL_CFLAGS	:=	$$(sdl-config --cflags)
- SDL_LIBS	:=	$$(sdl-config --libs)
- 
-+GDKPIXBUF_CFLAGS	:=	$$(pkg-config gdk-pixbuf-2.0 --cflags)
-+GDKPIXBUF_LIBS	:=	$$(pkg-config gdk-pixbuf-2.0 --libs)
-+
-+GTK_CFLAGS	:=	$$(pkg-config gtk+-2.0 --cflags)
-+GTK_LIBS	:=	$$(pkg-config gtk+-2.0 --libs)
-+
- 
- all: green
- 
-@@ -28,13 +34,14 @@
- 	$(INSTALL) green.1 $(MANDIR)/man1/
- 
- green: main.o green.o sdl.o
--	$(CC) $^ $(POPPLER_LIBS) $(SDL_LIBS) -o $@
-+	$(CC) $^ $(POPPLER_LIBS) $(SDL_LIBS) $(GDKPIXBUF_LIBS) $(GTK_LIBS) -o $@
- 
- main.o: main.c green.h
--	$(CC) $(CONFIG) $(CFLAGS) -c $< $(POPPLER_CFLAGS) -o $@
-+	$(CC) $(CONFIG) $(CFLAGS) $(GDKPIXBUF_CFLAGS) -c $< $(POPPLER_CFLAGS) -o $@
- 
- green.o: green.c green.h
--	$(CC) $(CFLAGS) -c $< $(POPPLER_CFLAGS) -o $@
-+	$(CC) $(CFLAGS) -c $< $(POPPLER_CFLAGS)  $(GDKPIXBUF_CFLAGS) -o $@
- 
- sdl.o: sdl.c green.h
--	$(CC) $(CFLAGS) -c $< $(POPPLER_CFLAGS) $(SDL_CFLAGS) -o $@
-+	$(CC) $(CFLAGS) -c $< $(POPPLER_CFLAGS) $(SDL_CFLAGS) $(GDKPIXBUF_CFLAGS) $(GTK_CFLAGS) -o $@
-+
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35dc2bf8a77a..34cb053b14af 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -512,6 +512,7 @@ mapAliases {
   graylog-4_0 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
   graylog-4_3 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
   graylog-5_0 = throw "graylog 5.0.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.0.x to latest series."; # Added 2024-02-15
+  green-pdfviewer = throw "'green-pdfviewer' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   gringo = clingo; # added 2022-11-27
   grub2_full = grub2; # Added 2022-11-18
   gtetrinet = throw "'gtetrinet' has been removed because it depends on GNOME 2 libraries"; # Added 2024-06-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb7d56216dbf..0c1b1d50a1a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1860,10 +1860,6 @@ with pkgs;
 
   grc = python3Packages.callPackage ../tools/misc/grc { };
 
-  green-pdfviewer = callPackage ../applications/misc/green-pdfviewer {
-    SDL = SDL_sixel;
-  };
-
   gremlin-console = callPackage ../applications/misc/gremlin-console {
     openjdk = openjdk11;
   };
