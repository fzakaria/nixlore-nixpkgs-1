From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillo: refactor
Date: Tue, 04 Feb 2025 06:31:35 +0000
Message-ID: <379276.patch.f7ea7e5b6d2a@nixpkgs.nixlore.dev>
In-Reply-To: <379276@nixpkgs.nixlore.dev>
References: <379276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379276/commits/f7ea7e5b6d2a3e456edbda95b2e596fd04734c00
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dillo/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/di/dillo/package.nix b/pkgs/by-name/di/dillo/package.nix
index cc6b32b1d205..e32387f02ca2 100644
--- a/pkgs/by-name/di/dillo/package.nix
+++ b/pkgs/by-name/di/dillo/package.nix
@@ -3,16 +3,12 @@
   autoreconfHook,
   fetchFromGitHub,
   fltk,
-  giflib,
-  libXcursor,
-  libXi,
-  libXinerama,
   libjpeg,
   libpng,
+  libwebp,
   libressl,
   mbedtls,
   openssl,
-  perl,
   pkg-config,
   stdenv,
   which,
@@ -48,15 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fltk
-    giflib
-    libXcursor
-    libXi
-    libXinerama
     libjpeg
     libpng
-    perl
+    libwebp
     ssl
+    fltk
   ];
 
   outputs = [
@@ -88,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "dillo";
     maintainers = with lib.maintainers; [ ];
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
   };
 })
