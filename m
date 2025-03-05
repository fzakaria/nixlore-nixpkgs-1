From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rott: remove SDL_compat workaround
Date: Wed, 05 Mar 2025 18:42:45 +0000
Message-ID: <387357.patch.16ed9c78b70f@nixpkgs.nixlore.dev>
In-Reply-To: <387357@nixpkgs.nixlore.dev>
References: <387357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387357/commits/16ed9c78b70f4d851d58c115feca8978611fda0c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rott/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
index a91187730151..f9d39a527daa 100644
--- a/pkgs/games/rott/default.nix
+++ b/pkgs/games/rott/default.nix
@@ -44,12 +44,6 @@ stdenv.mkDerivation rec {
     "SHAREWARE=${if buildShareware then "1" else "0"}"
   ];
 
-  # when using SDL_compat instead of SDL1, SDL_mixer isn't correctly detected,
-  # but there is no harm just specifying it
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${lib.getDev SDL_mixer}/include/SDL"
-  ];
-
   installPhase = ''
     runHook preInstall
 
