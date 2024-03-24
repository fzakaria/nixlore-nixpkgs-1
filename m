From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] graphicsmagick: remove patch
Date: Sun, 24 Mar 2024 04:34:10 +0000
Message-ID: <298535.patch.dd65942c9a5a@nixpkgs.nixlore.dev>
In-Reply-To: <298535@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535/commits/dd65942c9a5a6d1904645b7770a862576d8a0997
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the security breach was solved upstream.
---
 .../gr/graphicsmagick/001-disable-popen.patch        | 12 ------------
 pkgs/by-name/gr/graphicsmagick/package.nix           |  7 -------
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch

diff --git a/pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch b/pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch
deleted file mode 100644
index 3cda06c3f07c..000000000000
--- a/pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
-
---- a/magick/blob.c Sat Nov 07 14:49:16 2015 -0600
-+++ b/magick/blob.c Sun May 29 14:12:57 2016 -0500
-@@ -68,6 +68,7 @@
- */
- #define DefaultBlobQuantum  65541
- 
-+#undef HAVE_POPEN
- 
- /*
-   Enum declarations.
diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index fd637592bde0..fb6a9fbd29af 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -33,13 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "man" ];
 
-  patches = [
-    # CVE Request: GraphicsMagick and ImageMagick popen() shell vulnerability
-    # via filename
-    # https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
-    ./001-disable-popen.patch
-  ];
-
   buildInputs = [
     bzip2
     freetype
