From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] dmenu: remove pkg-config
Date: Sat, 12 Jul 2025 16:26:52 +0000
Message-ID: <424634.patch.2a48fede3a25@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/2a48fede3a25f75619ee3363638a3c96bc553771
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's no longer necessary + this allows for compiling with extraLibs, if
config.mk was patched
---
 pkgs/by-name/dm/dmenu/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 3a3694646cc5..41c301226052 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -6,7 +6,6 @@
   libX11,
   libXinerama,
   libXft,
-  pkg-config,
   zlib,
   writeText,
   # customization
@@ -27,7 +26,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Go9T5v0tdJg57IcMXiez4U2lw+6sv8uUXRWeHVQzeV8=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     fontconfig
     libX11
@@ -53,9 +51,6 @@ stdenv.mkDerivation rec {
     makeFlagsArray+=(
       PREFIX="$out"
       CC="$CC"
-      # default config.mk hardcodes dependent libraries and include paths
-      INCS="`$PKG_CONFIG --cflags fontconfig x11 xft xinerama`"
-      LIBS="`$PKG_CONFIG --libs   fontconfig x11 xft xinerama`"
     )
   '';
 
