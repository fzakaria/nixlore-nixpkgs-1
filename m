From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! SDL2_classic_image: defer to SDL2.sdlLibs
Date: Wed, 14 May 2025 21:38:45 +0000
Message-ID: <407174.patch.e5abe98245d0@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/e5abe98245d0efd7260b42bd5898a319f422df93
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic_image/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_classic_image/package.nix b/pkgs/by-name/sd/SDL2_classic_image/package.nix
index 650593394f56..285e3d65b156 100644
--- a/pkgs/by-name/sd/SDL2_classic_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic_image/package.nix
@@ -2,4 +2,4 @@
   SDL2_classic,
   enableSTB ? null,
 }:
-if enableSTB == null then SDL2_classic.sdlLibs.SDL2_image else SDL2_classic.sdlLibs.SDL2_image.override { }
+if enableSTB == null then SDL2_classic.sdlLibs.SDL2_image else SDL2_classic.sdlLibs.SDL2_image.override { inherit enableSTB; }
