From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pstoedit: 3.78 -> 4.01
Date: Sat, 28 Sep 2024 03:48:15 +0000
Message-ID: <345005.patch.4cda61514716@nixpkgs.nixlore.dev>
In-Reply-To: <345005@nixpkgs.nixlore.dev>
References: <345005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345005/commits/4cda61514716bf8c4f30b848c20b30cb366030f0
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pstoedit/default.nix      | 59 ++++++++++++-------
 .../pstoedit/pstoedit-gs-9.22-compat.patch    | 13 ----
 2 files changed, 37 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/graphics/pstoedit/pstoedit-gs-9.22-compat.patch

diff --git a/pkgs/tools/graphics/pstoedit/default.nix b/pkgs/tools/graphics/pstoedit/default.nix
index c9e8512b7755..ae52021be8c8 100644
--- a/pkgs/tools/graphics/pstoedit/default.nix
+++ b/pkgs/tools/graphics/pstoedit/default.nix
@@ -1,34 +1,49 @@
-{ stdenv, fetchurl, pkg-config, darwin, lib
-, zlib, ghostscript, imagemagick, plotutils, gd
-, libjpeg, libwebp, libiconv
+{
+  stdenv,
+  fetchurl,
+  pkg-config,
+  darwin,
+  lib,
+  zlib,
+  ghostscript,
+  imagemagick,
+  plotutils,
+  gd,
+  libjpeg,
+  libwebp,
+  libiconv,
 }:
-
 stdenv.mkDerivation rec {
   pname = "pstoedit";
-  version = "3.78";
+  version = "4.01";
 
   src = fetchurl {
     url = "mirror://sourceforge/pstoedit/pstoedit-${version}.tar.gz";
-    sha256 = "sha256-jMKONLx/iNkTeA+AdOgT3VqqCsIFams21L8ASg6Q2AE=";
+    sha256 = "sha256-RZdlq3NssQ+VVKesAsXqfzVcbC6fz9IXYRx9UQKxB2s=";
   };
 
-  #
-  # Turn on "-rdb" option (REALLYDELAYBIND) by default to ensure compatibility with gs-9.22
-  #
-  patches = [ ./pstoedit-gs-9.22-compat.patch  ];
-
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    libiconv ApplicationServices
-  ]);
-
-  # '@LIBPNG_LDFLAGS@' is no longer substituted by autoconf (the code is commented out)
-  # so we need to remove it from the pkg-config file as well
-  preConfigure = ''
-    substituteInPlace config/pstoedit.pc.in --replace '@LIBPNG_LDFLAGS@' ""
-  '';
+  buildInputs =
+    [
+      zlib
+      ghostscript
+      imagemagick
+      plotutils
+      gd
+      libjpeg
+      libwebp
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        libiconv
+        ApplicationServices
+      ]
+    );
 
   meta = with lib; {
     description = "Translates PostScript and PDF graphics into other vector formats";
diff --git a/pkgs/tools/graphics/pstoedit/pstoedit-gs-9.22-compat.patch b/pkgs/tools/graphics/pstoedit/pstoedit-gs-9.22-compat.patch
deleted file mode 100644
index 64fe805d5015..000000000000
--- a/pkgs/tools/graphics/pstoedit/pstoedit-gs-9.22-compat.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/pstoeditoptions.h b/src/pstoeditoptions.h
-index 7846883..0fb6a6f 100755
---- a/src/pstoeditoptions.h
-+++ b/src/pstoeditoptions.h
-@@ -453,7 +453,7 @@ private:
- 		"Later versions of Ghostscript will probably support -dDELAYBIND again. "
- 		"But also in that case the security risk remains. So be careful with what "
- 		"files you process with pstoedit and Ghostscript.",
--		false),	//
-+		true),	//
- #endif
- 	pagetoextract		(true, "-page","page number",g_t,"extract a specific page: 0 means all pages",
- 		"Select a single page from a multi-page PostScript or PDF file.",
