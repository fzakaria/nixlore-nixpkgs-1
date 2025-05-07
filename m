From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_compat: mark broken on darwin
Date: Wed, 07 May 2025 15:14:54 +0000
Message-ID: <404948.patch.393b101af4fe@nixpkgs.nixlore.dev>
In-Reply-To: <404948@nixpkgs.nixlore.dev>
References: <404948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404948/commits/393b101af4fe831172175b235730d59268b16a53
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_compat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index 59788c98bbcf..c6f45289b16d 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "sdl-config";
     maintainers = with lib.maintainers; [ peterhoeg ];
     teams = [ lib.teams.sdl ];
+    broken = stdenv.hostPlatform.isDarwin;
     platforms = lib.platforms.all;
   };
 })
