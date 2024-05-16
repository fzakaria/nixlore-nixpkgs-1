From: "eriedaberrie" <eriedaberrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2_ttf: use FreeType from nixpkgs
Date: Thu, 16 May 2024 20:49:22 +0000
Message-ID: <312300.patch.d9ef62395533@nixpkgs.nixlore.dev>
In-Reply-To: <312300@nixpkgs.nixlore.dev>
References: <312300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312300/commits/d9ef62395533238da3b11a6a78a7b1d0f87218ca
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2_ttf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL2_ttf/default.nix b/pkgs/development/libraries/SDL2_ttf/default.nix
index 3407478b39b1..1f02d4ba5da2 100644
--- a/pkgs/development/libraries/SDL2_ttf/default.nix
+++ b/pkgs/development/libraries/SDL2_ttf/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-1Iy9HOR1ueF4IGvzty1Wtm2E1E9krAWAMyg5YjTWdyM=";
   };
 
-  configureFlags = [ "--disable-harfbuzz-builtin" ]
+  configureFlags = [ "--disable-freetype-builtin" "--disable-harfbuzz-builtin" ]
     ++ lib.optionals stdenv.isDarwin [ "--disable-sdltest" ];
 
   nativeBuildInputs = [ pkg-config ];
