From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] manaplus: don't use sdl-config
Date: Mon, 06 Jan 2025 18:25:40 +0000
Message-ID: <371516.patch.8093631355ad@nixpkgs.nixlore.dev>
In-Reply-To: <371516@nixpkgs.nixlore.dev>
References: <371516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371516/commits/8093631355ad2406aeba001a7e4854fb5910d285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks cross-compilation when SDL2 itself can cross-compile, which is currently
blocked by timidity cross.

(cherry picked from commit 3b60aae3bf381d5f7bdf22fcee9ccb4df19ff46a)
---
 pkgs/by-name/ma/manaplus/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
index e9ce75c4b051..e78f6fc08a02 100644
--- a/pkgs/by-name/ma/manaplus/package.nix
+++ b/pkgs/by-name/ma/manaplus/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    SDL2
     autoreconfHook
     pkg-config
   ];
