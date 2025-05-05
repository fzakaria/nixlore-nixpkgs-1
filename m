From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sdl2-compat: add `sdl2` to pkg-config modules
Date: Mon, 05 May 2025 22:30:01 +0000
Message-ID: <404501.patch.7c848b073966@nixpkgs.nixlore.dev>
In-Reply-To: <404501@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501/commits/7c848b07396625b5f7215ca528145b22af48582e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sdl2` should also be present as a module to ensure that it's detected
by applications using `pkg-config` for SDL2 detection.
---
 pkgs/by-name/sd/sdl2-compat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index e7fec71ac32a..7a5972909def 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -108,6 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
       marcin-serwin
     ];
     platforms = lib.platforms.all;
-    pkgConfigModules = [ "sdl2-compat" ];
+    pkgConfigModules = [
+      "sdl2-compat"
+      "sdl2"
+    ];
   };
 })
