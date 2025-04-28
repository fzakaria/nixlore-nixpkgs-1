From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vorbis-tools: fix for gcc-14
Date: Mon, 28 Apr 2025 15:03:14 +0000
Message-ID: <402559.patch.91c90d8e3994@nixpkgs.nixlore.dev>
In-Reply-To: <402559@nixpkgs.nixlore.dev>
References: <402559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402559/commits/91c90d8e39949a5f728ed21dad84926b714456e8
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b1717536823eac2c40f53eedc2cd21dbc74dd0f)
---
 pkgs/applications/audio/vorbis-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/vorbis-tools/default.nix b/pkgs/applications/audio/vorbis-tools/default.nix
index f2ac6d6fd4eb..c824ffddde59 100644
--- a/pkgs/applications/audio/vorbis-tools/default.nix
+++ b/pkgs/applications/audio/vorbis-tools/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     sha256 = "1c7h4ivgfdyygz2hyh6nfibxlkz8kdk868a576qkkjgj5gn78xyv";
   };
 
-  patches = lib.optionals stdenv.cc.isClang [
+  patches = [
     # Fixes a call to undeclared function `utf8_decode`.
     # https://github.com/xiph/vorbis-tools/pull/33
     (fetchpatch {
