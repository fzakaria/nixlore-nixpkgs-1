From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdc: 1.24.1 -> 1.25
Date: Wed, 05 Mar 2025 02:10:28 +0000
Message-ID: <387150.patch.e73c9403cfc8@nixpkgs.nixlore.dev>
In-Reply-To: <387150@nixpkgs.nixlore.dev>
References: <387150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387150/commits/e73c9403cfc81857ecd29e85fad6f4b7fa7adc45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncdc/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncdc/package.nix b/pkgs/by-name/nc/ncdc/package.nix
index b1d313868100..e5c3c4d8c082 100644
--- a/pkgs/by-name/nc/ncdc/package.nix
+++ b/pkgs/by-name/nc/ncdc/package.nix
@@ -11,20 +11,23 @@
   gnutls,
   perl,
   libmaxminddb,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdc";
-  version = "1.24.1";
+  version = "1.25";
 
   src = fetchurl {
     url = "https://dev.yorhel.nl/download/ncdc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Koq5rX1D8Bj8c7qLq9aJ36RKuozsU7iOR3AYXLl3ePc=";
+    # Hashes listed at https://dev.yorhel.nl/download
+    sha256 = "b9be58e7dbe677f2ac1c472f6e76fad618a65e2f8bf1c7b9d3d97bc169feb740";
   };
 
   nativeBuildInputs = [
     perl
     pkg-config
+    versionCheckHook
   ];
   buildInputs = [
     ncurses
@@ -38,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-geoip" ];
 
+  doInstallCheck = true;
+
   meta = {
     changelog = "https://dev.yorhel.nl/ncdc/changes";
     description = "Modern and lightweight direct connect client with a friendly ncurses interface";
