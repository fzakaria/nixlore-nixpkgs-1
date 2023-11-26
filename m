From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] apt: fix apt-key's shell dependencies
Date: Sun, 26 Nov 2023 10:24:08 +0000
Message-ID: <270095.patch.8ff70ef50c81@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/8ff70ef50c817c75f997dc8d159acf4399def1ea
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index c006fe9586f0..7e9496fd7523 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -19,6 +19,7 @@
 , libxslt
 , lz4
 , p11-kit
+, patsh
 , perlPackages
 , pkg-config
 , triehash
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     gtest
     (lib.getBin libxslt)
+    patsh
     pkg-config
     triehash
   ];
@@ -83,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     # the following error:
     # E: Unable to determine a suitable packaging system type
     ln -s ${lib.getBin dpkg}/bin/dpkg $out/bin/dpkg
+
+    # apt-key is a shell script, as such, we need to specify its dependencies,
+    # since $PATH could be controlled by other packages
+    patsh -f $out/bin/apt-key -s ${builtins.storeDir}
   '';
 
   patches = [
