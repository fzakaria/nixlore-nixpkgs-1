From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/49] guile-sdl: unbreak in Darwin
Date: Wed, 01 May 2024 22:02:30 +0000
Message-ID: <308379.patch.51ebfa8f7834@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/51ebfa8f7834f66d7f7ae2b641c343fc86055b83
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-sdl/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-sdl/package.nix b/pkgs/by-name/gu/guile-sdl/package.nix
index 27adc43a67aa..c8c0085e92b8 100644
--- a/pkgs/by-name/gu/guile-sdl/package.nix
+++ b/pkgs/by-name/gu/guile-sdl/package.nix
@@ -52,8 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.gnu.org/software/guile-sdl/";
     description = "Guile bindings for SDL";
-    # configure: error: *** SDL version  not found!
-    broken = stdenv.isDarwin;
     license = lib.licenses.gpl3Plus;
     maintainers = lib.teams.sdl.members
                   ++ (with lib.maintainers; [ vyp ]);
