From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] figlet: modernize package
Date: Sat, 05 Apr 2025 08:30:05 +0000
Message-ID: <396255.patch.0104c3cb706b@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/0104c3cb706bb7e236771c0b6eaafecf7de17e12
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Add `meta.mainProgram`.
2. Use `finalAttrs` instead of `rec`.
3. Update hashes to the new style.
---
 pkgs/by-name/fi/figlet/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fi/figlet/package.nix b/pkgs/by-name/fi/figlet/package.nix
index 5b13d3631fc1..edc900d718b1 100644
--- a/pkgs/by-name/fi/figlet/package.nix
+++ b/pkgs/by-name/fi/figlet/package.nix
@@ -5,15 +5,14 @@
   fetchpatch,
   fetchzip,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "figlet";
   version = "2.2.5";
 
   # some tools can be found here ftp://ftp.figlet.org/pub/figlet/util/
   src = fetchurl {
-    url = "ftp://ftp.figlet.org/pub/figlet/program/unix/figlet-${version}.tar.gz";
-    sha256 = "0za1ax15x7myjl8jz271ybly8ln9kb9zhm1gf6rdlxzhs07w925z";
+    url = "ftp://ftp.figlet.org/pub/figlet/program/unix/figlet-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-v4jED9Dwd9qycS9U+NOayVLk6fLhiC8Rlb6eXkJXQX0=";
   };
 
   contributed = fetchzip {
@@ -25,12 +24,12 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       url = "https://git.alpinelinux.org/aports/plain/main/figlet/musl-fix-cplusplus-decls.patch?h=3.4-stable&id=71776c73a6f04b6f671430f702bcd40b29d48399";
       name = "musl-fix-cplusplus-decls.patch";
-      sha256 = "1720zgrfk9makznqkbjrnlxm7nnhk6zx7g458fv53337n3g3zn7j";
+      sha256 = "sha256-8tg/3rBnjFG2Q4W807+Z0NpTO7VZrontn6qm6fL7QJw=";
     })
     (fetchpatch {
       url = "https://github.com/cmatsuoka/figlet/commit/9a50c1795bc32e5a698b855131ee87c8d7762c9e.patch";
       name = "unistd-on-darwin.patch";
-      sha256 = "hyfY87N+yuAwjsBIjpgvcdJ1IbzlR4A2yUJQSzShCRI=";
+      sha256 = "sha256-hyfY87N+yuAwjsBIjpgvcdJ1IbzlR4A2yUJQSzShCRI=";
     })
   ];
 
@@ -40,7 +39,7 @@ stdenv.mkDerivation rec {
     "LD:=$(CC)"
   ];
 
-  postInstall = "cp -ar ${contributed}/* $out/share/figlet/";
+  postInstall = "cp -ar ${finalAttrs.contributed}/* $out/share/figlet/";
 
   doCheck = true;
 
@@ -50,5 +49,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.afl21;
     maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.unix;
+    mainProgram = "figlet";
   };
-}
+})
