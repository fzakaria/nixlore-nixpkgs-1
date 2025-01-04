From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] bitcoin: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:50 +0000
Message-ID: <370995.patch.17193dd6d939@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/17193dd6d939b6d9433c669e79c89106765e15b9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bitcoin/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 03f518cbab92..43f72f4bba1c 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -95,10 +95,6 @@ stdenv.mkDerivation rec {
       install -Dm644 share/pixmaps/bitcoin256.png $out/share/pixmaps/bitcoin.png
     '';
 
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export MACOSX_DEPLOYMENT_TARGET=10.13
-  '';
-
   configureFlags =
     [
       "--with-boost-libdir=${boost.out}/lib"
