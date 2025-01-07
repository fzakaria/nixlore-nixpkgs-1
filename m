From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neofetch: Fix build on OpenBSD
Date: Tue, 07 Jan 2025 07:33:16 +0000
Message-ID: <371710.patch.3fd798e7b80f@nixpkgs.nixlore.dev>
In-Reply-To: <371710@nixpkgs.nixlore.dev>
References: <371710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371710/commits/3fd798e7b80f73d5a600506577054c6727f87190
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neofetch/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neofetch/package.nix b/pkgs/by-name/ne/neofetch/package.nix
index 8d241b7a5531..d8e00c35c0b3 100644
--- a/pkgs/by-name/ne/neofetch/package.nix
+++ b/pkgs/by-name/ne/neofetch/package.nix
@@ -5,7 +5,7 @@
   bash,
   makeWrapper,
   pciutils,
-  x11Support ? true,
+  x11Support ? !stdenvNoCC.isOpenBSD,
   ueberzug,
   fetchpatch,
 }:
@@ -55,7 +55,9 @@ stdenvNoCC.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/neofetch \
-      --prefix PATH : ${lib.makeBinPath ([ pciutils ] ++ lib.optional x11Support ueberzug)}
+      --prefix PATH : ${
+        lib.makeBinPath (lib.optional (!stdenvNoCC.isOpenBSD) pciutils ++ lib.optional x11Support ueberzug)
+      }
   '';
 
   makeFlags = [
