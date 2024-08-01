From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] harvid: fix on Darwin
Date: Thu, 01 Aug 2024 17:06:06 +0000
Message-ID: <331558.patch.0793d3ec355f@nixpkgs.nixlore.dev>
In-Reply-To: <331558@nixpkgs.nixlore.dev>
References: <331558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331558/commits/0793d3ec355fb761a9164b58aba2535117d03436
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harvid/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harvid/package.nix b/pkgs/by-name/ha/harvid/package.nix
index d0b417515291..cdb6e4115b87 100644
--- a/pkgs/by-name/ha/harvid/package.nix
+++ b/pkgs/by-name/ha/harvid/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  which,
+  unixtools,
+  cctools,
   ffmpeg,
   libjpeg,
   libpng,
@@ -20,7 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-p0W+rKHH/iuGOcRjl6b4s6jQYkm7bqWCz849SDI/7fQ=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs =
+    [ pkg-config ]
+    ++ lib.optionals stdenv.isDarwin [
+      which
+      unixtools.xxd
+    ];
 
   buildInputs = [
     ffmpeg
@@ -28,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ];
 
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace libharvid/Makefile \
+      --replace-fail /usr/bin/libtool ${cctools}/bin/libtool
+  '';
+
   makeFlags = [
     "PREFIX=$(out)"
     "VERSION=v${finalAttrs.version}"
@@ -48,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://x42.github.io/harvid";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.mitchmindtree ];
     mainProgram = "harvid";
   };
