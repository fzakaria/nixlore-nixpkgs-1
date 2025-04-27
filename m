From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freeciv_* only add sdl deps to _sdl2 variant
Date: Sun, 27 Apr 2025 02:34:30 +0000
Message-ID: <402189.patch.21860504bda6@nixpkgs.nixlore.dev>
In-Reply-To: <402189@nixpkgs.nixlore.dev>
References: <402189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402189/commits/21860504bda67416c3a99702f87ced4e8d88f571
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeciv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index 60652af54a3a..13154fab62d8 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
       libiconv
       icu
     ]
-    ++ [
+    ++ lib.optionals sdl2Client [
       SDL2
       SDL2_mixer
       SDL2_image
