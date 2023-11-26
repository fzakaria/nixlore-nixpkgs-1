From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] apt: parameterized nixStoreDir
Date: Sun, 26 Nov 2023 10:24:13 +0000
Message-ID: <270095.patch.ddb53ac82faf@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/ddb53ac82fafadf3b71bb3e7eb01f7bda69ea517
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index 7e9496fd7523..f7f62f8e6e95 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -1,4 +1,5 @@
 { lib
+, config
 , stdenv
 , fetchurl
 , bzip2
@@ -30,6 +31,7 @@
 , zstd
 , withDocs ? true
 , withNLS ? true
+, nixStoreDir ? config.nix.storeDir or builtins.storeDir
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -88,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # apt-key is a shell script, as such, we need to specify its dependencies,
     # since $PATH could be controlled by other packages
-    patsh -f $out/bin/apt-key -s ${builtins.storeDir}
+    patsh -f $out/bin/apt-key -s ${nixStoreDir}
   '';
 
   patches = [
