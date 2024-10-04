From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] guile-sdl: refactor
Date: Fri, 04 Oct 2024 16:38:36 +0000
Message-ID: <346464.patch.ed18b8c474ee@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/ed18b8c474eed237eb3c97df41e725bc0eafae79
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-sdl/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gu/guile-sdl/package.nix b/pkgs/by-name/gu/guile-sdl/package.nix
index b996e6d84b47..6f402bc562e1 100644
--- a/pkgs/by-name/gu/guile-sdl/package.nix
+++ b/pkgs/by-name/gu/guile-sdl/package.nix
@@ -47,9 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
         paths = finalAttrs.buildInputs;
       };
     in
-    [
-      "SDLMINUSI=-I${sdl-env}/include/SDL"
-    ];
+    [ "SDLMINUSI=-I${sdl-env}/include/SDL" ];
 
   strictDeps = true;
 
@@ -59,8 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/guile-sdl/";
     description = "Guile bindings for SDL";
     license = lib.licenses.gpl3Plus;
-    maintainers = lib.teams.sdl.members
-                  ++ (with lib.maintainers; [ ]);
+    maintainers = lib.teams.sdl.members ++ (with lib.maintainers; [ ]);
     inherit (guile.meta) platforms;
   };
 })
