From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_ttf: fix build on darwin
Date: Sun, 06 Apr 2025 22:19:48 +0000
Message-ID: <396668.patch.c2de1554f05b@nixpkgs.nixlore.dev>
In-Reply-To: <396668@nixpkgs.nixlore.dev>
References: <396668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396668/commits/c2de1554f05b96eb27d8cc84345313420205de9b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, the build failed with:

Undefined symbols for architecture arm64:
  "_iconv", referenced from:
      _SDL_main in showfont.o
  "_iconv_close", referenced from:
      _SDL_main in showfont.o
  "_iconv_open", referenced from:
      _SDL_main in showfont.o

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/sd/SDL_ttf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/SDL_ttf/package.nix b/pkgs/by-name/sd/SDL_ttf/package.nix
index dbbb1fff2b71..d6f12b8287d9 100644
--- a/pkgs/by-name/sd/SDL_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL_ttf/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature enableSdltest "sdltest")
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
   strictDeps = true;
 
   passthru.updateScript = unstableGitUpdater {
