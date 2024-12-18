From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] manaplus: don't use sdl-config
Date: Wed, 18 Dec 2024 22:17:14 +0000
Message-ID: <366351.patch.3b60aae3bf38@nixpkgs.nixlore.dev>
In-Reply-To: <366351@nixpkgs.nixlore.dev>
References: <366351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366351/commits/3b60aae3bf381d5f7bdf22fcee9ccb4df19ff46a
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks cross-compilation when SDL2 itself can cross-compile, which is currently
blocked by timidity cross.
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
