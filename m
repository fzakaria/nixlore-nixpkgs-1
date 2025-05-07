From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_gfx: mark broken on darwin
Date: Wed, 07 May 2025 15:16:39 +0000
Message-ID: <404949.patch.622a91027a5c@nixpkgs.nixlore.dev>
In-Reply-To: <404949@nixpkgs.nixlore.dev>
References: <404949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404949/commits/622a91027a5ce1d600f916b6f818c5d5d965f62c
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_gfx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/SDL_gfx/package.nix b/pkgs/by-name/sd/SDL_gfx/package.nix
index 85ff0a8d4fb3..2db873eb41ac 100644
--- a/pkgs/by-name/sd/SDL_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL_gfx/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.zlib;
     teams = [ lib.teams.sdl ];
+    broken = stdenv.hostPlatform.isDarwin;
     inherit (SDL.meta) platforms;
   };
 })
