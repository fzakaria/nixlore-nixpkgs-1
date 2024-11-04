From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_ttf: fix sdltest configure flag
Date: Mon, 04 Nov 2024 02:55:01 +0000
Message-ID: <353563.patch.e0b41a76dda8@nixpkgs.nixlore.dev>
In-Reply-To: <353563@nixpkgs.nixlore.dev>
References: <353563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353563/commits/e0b41a76dda8a7788007fbb78e9600dcfffb8e03
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The leading dash in the flagname resulted in sdltest not being toggled at
all, which broke the darwin build.
---
 pkgs/by-name/sd/SDL_ttf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL_ttf/package.nix b/pkgs/by-name/sd/SDL_ttf/package.nix
index bd40d331b9b9..2617f8e28eff 100644
--- a/pkgs/by-name/sd/SDL_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL_ttf/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    (lib.enableFeature enableSdltest "-sdltest")
+    (lib.enableFeature enableSdltest "sdltest")
   ];
 
   strictDeps = true;
