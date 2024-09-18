From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sng: refactor
Date: Wed, 18 Sep 2024 14:11:40 +0000
Message-ID: <342809.patch.5a1faea67554@nixpkgs.nixlore.dev>
In-Reply-To: <342809@nixpkgs.nixlore.dev>
References: <342809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342809/commits/5a1faea6755447f787e3d84a526c1fec41e88d54
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- finalAttrs
- strictDeps
- no nested with
---
 pkgs/by-name/sn/sng/package.nix | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sn/sng/package.nix b/pkgs/by-name/sn/sng/package.nix
index a8db32128a5e..886ff566509c 100644
--- a/pkgs/by-name/sn/sng/package.nix
+++ b/pkgs/by-name/sn/sng/package.nix
@@ -1,26 +1,32 @@
-{ lib, stdenv, fetchurl, libpng, netpbm }:
+{
+  lib,
+  fetchurl,
+  libpng,
+  netpbm,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sng";
   version = "1.1.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/sng/sng-${version}.tar.gz";
-    sha256 = "06a6ydvx9xb3vxvrzdrg3hq0rjwwj9ibr7fyyxjxq6qx1j3mb70i";
+    url = "mirror://sourceforge/sng/sng-${finalAttrs.version}.tar.gz";
+    hash = "sha256-EZxVhwwdG9xl996dvGKSnMsMMBwvt59332P11HfzRhk=";
   };
 
   buildInputs = [ libpng ];
 
-  configureFlags = [
-    "--with-rgbtxt=${netpbm.out}/share/netpbm/misc/rgb.txt"
-  ];
+  configureFlags = [ "--with-rgbtxt=${netpbm.out}/share/netpbm/misc/rgb.txt" ];
 
-  meta = with lib; {
-    description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
+  strictDeps = true;
+
+  meta = {
     homepage = "https://sng.sourceforge.net/";
-    license = licenses.zlib;
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.unix;
+    description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
+    license = lib.licenses.zlib;
     mainProgram = "sng";
+    maintainers = with lib.maintainers; [ dezgeg ];
+    platforms = lib.platforms.unix;
   };
-}
+})
