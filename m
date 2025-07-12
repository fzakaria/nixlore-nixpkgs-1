From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fio: enable nbd engine
Date: Sat, 12 Jul 2025 02:11:27 +0000
Message-ID: <424491.patch.8054c4a5b6b7@nixpkgs.nixlore.dev>
In-Reply-To: <424491@nixpkgs.nixlore.dev>
References: <424491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424491/commits/8054c4a5b6b7d8e29228301493826826ed92d101
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index a297164ad7aa..edea623ffaf9 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -4,10 +4,13 @@
   fetchFromGitHub,
   makeWrapper,
   libaio,
+  pkg-config,
   python3,
   zlib,
   withGnuplot ? false,
-  gnuplot ? null,
+  gnuplot,
+  withLibnbd ? true,
+  libnbd,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,16 +28,20 @@ stdenv.mkDerivation rec {
     python3
     zlib
   ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio;
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio
+  ++ lib.optional withLibnbd libnbd;
 
   # ./configure does not support autoconf-style --build=/--host=.
   # We use $CC instead.
   configurePlatforms = [ ];
 
+  configureFlags = lib.optional withLibnbd "--enable-libnbd";
+
   dontAddStaticConfigureFlags = true;
 
   nativeBuildInputs = [
     makeWrapper
+    pkg-config
     python3.pkgs.wrapPython
   ];
 
