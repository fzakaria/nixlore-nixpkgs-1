From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ted: enable on darwin
Date: Tue, 03 Jun 2025 01:33:03 +0000
Message-ID: <413439.patch.458507324d66@nixpkgs.nixlore.dev>
In-Reply-To: <413439@nixpkgs.nixlore.dev>
References: <413439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413439/commits/458507324d66da2b52bcc3ae3c39094441075ca7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/te/ted/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index b8da10b305da..cf78bc44881a 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -9,10 +9,11 @@
   libjpeg,
   libtiff,
   libpng,
-  gtk2,
+  gtk2-x11,
   libpaper,
   makeWrapper,
   ghostscript,
+  libXft,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,6 +57,8 @@ stdenv.mkDerivation rec {
     "compile.shared"
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
   installPhase = ''
     runHook preInstall
 
@@ -91,8 +94,9 @@ stdenv.mkDerivation rec {
     libjpeg
     libtiff
     libpng
-    gtk2
+    gtk2-x11
     libpaper
+    libXft
   ];
 
   meta = with lib; {
@@ -112,7 +116,6 @@ stdenv.mkDerivation rec {
     homepage = "https://nllgg.nl/Ted/";
     license = licenses.gpl2Only;
     platforms = platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [ obadz ];
   };
 }
