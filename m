From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corsix-th: darwin build, add maintainer
Date: Tue, 11 Jun 2024 00:55:18 +0000
Message-ID: <318535.r2109014660@nixpkgs.nixlore.dev>
In-Reply-To: <318535@nixpkgs.nixlore.dev>
References: <318535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318535#pullrequestreview-2109014660
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- i don't see a reason to remove the `finalAttrs` pattern
- can put lua.withPackages in the buildInputs. no need for luaEnv attribute
- i think `lua.withPackages` brings in `lua` so can remove `lua` from buildInputs

suggested changes
```diff
diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
index d50c55a0718d..885de2612361 100644
--- a/pkgs/games/corsix-th/default.nix
+++ b/pkgs/games/corsix-th/default.nix
@@ -18,14 +18,14 @@
 , nix-update-script
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corsix-th";
   version = "0.67";
 
   src = fetchFromGitHub {
     owner = "CorsixTH";
     repo = "CorsixTH";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-WA/VJqHXzBfVUBNtxCVsGBRzSRQ0pvDvAy03ntc0KZE=";
   };
 
@@ -33,14 +33,12 @@ stdenv.mkDerivation rec {
     ./darwin-cmake-no-fixup-bundle.patch
   ];
 
-  luaEnv = lua.withPackages(p: with p; [ luafilesystem lpeg luasec luasocket ]);
   nativeBuildInputs = [ cmake doxygen makeWrapper ];
 
   buildInputs = [
     ffmpeg
     freetype
-    lua
-    luaEnv
+    (lua.withPackages(p: with p; [ luafilesystem lpeg luasec luasocket ]))
     SDL2
     SDL2_mixer
     timidity
@@ -74,4 +72,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ hughobrien matteopacini ];
     platforms = platforms.linux ++ platforms.darwin;
   };
-}
+})
```
alternatively if don't want to expand luaEnv can put it in a let.
```nix
buildInputs = let
  luaEnv = lua.withPackages(p: with p; [ luafilesystem lpeg luasec luasocket ]);
in
[
  ...
  luaEnv
  ...
];
```
