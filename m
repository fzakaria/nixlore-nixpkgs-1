From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curseofwar-sdl: set mainProgram
Date: Tue, 07 Jan 2025 18:57:46 +0000
Message-ID: <371885.patch.921f410492df@nixpkgs.nixlore.dev>
In-Reply-To: <371885@nixpkgs.nixlore.dev>
References: <371885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371885/commits/921f410492dfd16449164dbb949dbfc5f9905081
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf3495ea8a6c6614b27274e0d67d512ef8fc07e7)
---
 pkgs/games/curseofwar/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/curseofwar/default.nix b/pkgs/games/curseofwar/default.nix
index 0a74065cec93..2bf91002024e 100644
--- a/pkgs/games/curseofwar/default.nix
+++ b/pkgs/games/curseofwar/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast-paced action strategy game";
     homepage = "https://a-nikolaev.github.io/curseofwar/";
     license = licenses.gpl3;
+    mainProgram = if SDL != null then "curseofwar-sdl" else "curseofwar";
     maintainers = with maintainers; [ fgaz ];
     platforms = platforms.all;
   };
