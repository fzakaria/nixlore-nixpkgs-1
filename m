From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libbde: 20221031 -> 20240502
Date: Sun, 29 Sep 2024 11:04:56 +0000
Message-ID: <345282.patch.f839f4a48023@nixpkgs.nixlore.dev>
In-Reply-To: <345282@nixpkgs.nixlore.dev>
References: <345282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345282/commits/f839f4a4802390065ee507d4f23487319b13837c
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbde/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libbde/package.nix b/pkgs/by-name/li/libbde/package.nix
index 59ee5342e367..acbdb3e1aa30 100644
--- a/pkgs/by-name/li/libbde/package.nix
+++ b/pkgs/by-name/li/libbde/package.nix
@@ -1,22 +1,20 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   fuse,
   ncurses,
   python3,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libbde";
-  version = "0-unstable-20221031";
+  version = "20240502";
 
-  src = fetchFromGitHub {
-    owner = "libyal";
-    repo = "libbde";
-    rev = "a7bf86d0907b84dfb551fdd3f6f548bd687fdcac";
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  src = fetchurl {
+    url = "https://github.com/libyal/libbde/releases/download/${finalAttrs.version}/libbde-alpha-${finalAttrs.version}.tar.gz";
+    hash = "sha256-La6rzBOfyBIXDn78vXb8GUt8jgQkzsqM38kRZ7t3Fp0=";
   };
 
   buildInputs = [
@@ -25,9 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  preInstall = ''
+    substituteInPlace pybde/Makefile \
+      --replace-fail '$(LIBTOOL) $(AM_LIBTOOLFLAGS) $(LIBTOOLFLAGS) --mode=install' ' '
+  '';
+
   configureFlags = [ "--enable-python" ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Library to access the BitLocker Drive Encryption (BDE) format";
