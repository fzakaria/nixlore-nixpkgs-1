From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beecrypt: modernize
Date: Sun, 09 Mar 2025 18:14:39 +0000
Message-ID: <388495.patch.359ed219acf5@nixpkgs.nixlore.dev>
In-Reply-To: <388495@nixpkgs.nixlore.dev>
References: <388495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388495/commits/359ed219acf5960b950399e7cb4714331bc061c9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beecrypt/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beecrypt/package.nix b/pkgs/by-name/be/beecrypt/package.nix
index df752b17d569..bc27463c3cf3 100644
--- a/pkgs/by-name/be/beecrypt/package.nix
+++ b/pkgs/by-name/be/beecrypt/package.nix
@@ -5,13 +5,13 @@
   m4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "beecrypt";
   version = "4.2.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/beecrypt/beecrypt-${version}.tar.gz";
-    sha256 = "0pf5k1c4nsj77jfq5ip0ra1gzx2q47xaa0s008fnn6hd11b1yvr8";
+    url = "mirror://sourceforge/beecrypt/beecrypt-${finalAttrs.version}.tar.gz";
+    hash = "sha256-KG8fVggNGmsdAkADpfohWPT/gsrgxoKdPEdqS1iYxV0=";
   };
 
   postPatch = ''
@@ -19,13 +19,16 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ m4 ];
+
   configureFlags = [
     "--disable-optimized"
     "--enable-static"
   ];
 
   meta = {
+    description = "Strong and fast cryptography toolkit library";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl2;
+    maintainers = [ ];
   };
-}
+})
