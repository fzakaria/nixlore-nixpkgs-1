From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] groestlcoin: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:51 +0000
Message-ID: <370995.patch.34d052e69671@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/34d052e696715b3ad4cda73f2bd7f823a8b7a85a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/groestlcoin/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
index 2922a0472312..d0de5fa729b3 100644
--- a/pkgs/applications/blockchains/groestlcoin/default.nix
+++ b/pkgs/applications/blockchains/groestlcoin/default.nix
@@ -92,10 +92,6 @@ stdenv.mkDerivation rec {
       install -Dm644 share/pixmaps/groestlcoin256.png $out/share/pixmaps/groestlcoin.png
     '';
 
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export MACOSX_DEPLOYMENT_TARGET=10.13
-  '';
-
   configureFlags =
     [
       "--with-boost-libdir=${boost.out}/lib"
