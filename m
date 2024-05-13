From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bb: nixfmt-rfc-style
Date: Mon, 13 May 2024 09:32:22 +0000
Message-ID: <311302.patch.f923bfff69e0@nixpkgs.nixlore.dev>
In-Reply-To: <311302@nixpkgs.nixlore.dev>
References: <311302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311302/commits/f923bfff69e0e67f16ce2d5cc82eecc727e97f71
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bb/default.nix | 32 +++++++++++++++++++--------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
index 89a0d75fc2b5..f142a053b52d 100644
--- a/pkgs/applications/misc/bb/default.nix
+++ b/pkgs/applications/misc/bb/default.nix
@@ -1,17 +1,30 @@
-{ stdenv, lib, fetchurl, darwin, aalib, ncurses, xorg, libmikmod }:
+{
+  stdenv,
+  lib,
+  fetchurl,
+  darwin,
+  aalib,
+  ncurses,
+  xorg,
+  libmikmod,
+}:
 
 stdenv.mkDerivation rec {
   pname = "bb";
   version = "1.3rc1";
 
   src = fetchurl {
-    url    = "mirror://sourceforge/aa-project/bb/${version}/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/aa-project/bb/${version}/${pname}-${version}.tar.gz";
     sha256 = "1i411glxh7g4pfg4gw826lpwngi89yrbmxac8jmnsfvrfb48hgbr";
   };
 
   buildInputs = [
-    aalib ncurses libmikmod
-    xorg.libXau xorg.libXdmcp xorg.libX11
+    aalib
+    ncurses
+    libmikmod
+    xorg.libXau
+    xorg.libXdmcp
+    xorg.libX11
   ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.CoreAudio;
 
   postPatch = lib.optionalString stdenv.isDarwin ''
@@ -19,15 +32,16 @@ stdenv.mkDerivation rec {
   '';
 
   # error: 'regparm' is not valid on this platform
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)
-    "-D__STRICT_ANSI__";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (
+    stdenv.isDarwin && stdenv.isAarch64
+  ) "-D__STRICT_ANSI__";
 
   meta = with lib; {
-    homepage    = "http://aa-project.sourceforge.net/bb";
+    homepage = "http://aa-project.sourceforge.net/bb";
     description = "AA-lib demo";
-    license     = licenses.gpl2Plus;
+    license = licenses.gpl2Plus;
     maintainers = [ maintainers.rnhmjoj ];
-    platforms   = platforms.unix;
+    platforms = platforms.unix;
     mainProgram = "bb";
   };
 }
