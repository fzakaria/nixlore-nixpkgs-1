From: "Timofey K" <timosha1113@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix build on mac m1
Date: Wed, 24 Apr 2024 17:20:50 +0000
Message-ID: <306591.patch.bc1e3810421e@nixpkgs.nixlore.dev>
In-Reply-To: <306591@nixpkgs.nixlore.dev>
References: <306591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306591/commits/bc1e3810421ee037eff67b8a7a1c88f3b9fc2a35
X-GitHub-Login: Onyad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vitetris/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/vitetris/default.nix b/pkgs/games/vitetris/default.nix
index f7e566b22084..afdd572badee 100644
--- a/pkgs/games/vitetris/default.nix
+++ b/pkgs/games/vitetris/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  makeFlags = [ "INSTALL=install" ];
+  makeFlags = [ "INSTALL=install" "CPPFLAGS=-Wno-implicit-int" ];
 
   meta = {
     description = "Terminal-based Tetris clone by Victor Nilsson";
