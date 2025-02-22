From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icbm3d: modernize
Date: Sat, 22 Feb 2025 12:46:32 +0000
Message-ID: <384230.patch.5d913ad30914@nixpkgs.nixlore.dev>
In-Reply-To: <384230@nixpkgs.nixlore.dev>
References: <384230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384230/commits/5d913ad309148e97e6b0bb979770f06ce6ddc8e7
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icbm3d/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ic/icbm3d/package.nix b/pkgs/by-name/ic/icbm3d/package.nix
index ecefe095c3c6..22a2fc0cc044 100644
--- a/pkgs/by-name/ic/icbm3d/package.nix
+++ b/pkgs/by-name/ic/icbm3d/package.nix
@@ -5,12 +5,13 @@
   libX11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icbm3d";
   version = "0.4";
+
   src = fetchurl {
-    url = "ftp://ftp.tuxpaint.org/unix/x/icbm3d/icbm3d.${version}.tar.gz";
-    sha256 = "1z9q01mj0v9qbwby5cajjc9wpvdw2ma5v1r639vraxpl9qairm4s";
+    url = "ftp://ftp.tuxpaint.org/unix/x/icbm3d/icbm3d.${finalAttrs.version}.tar.gz";
+    hash = "sha256-mtQcFU70dpV3GiaHXVQVvO3LE5NSseIXXzhtIGsAOP0=";
   };
 
   buildInputs = [ libX11 ];
@@ -22,8 +23,11 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp icbm3d $out/bin
+    runHook preInstall
+
+    install -Dm755 -t $out/bin icbm3d
+
+    runHook postInstall
   '';
 
   meta = {
@@ -33,4 +37,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
