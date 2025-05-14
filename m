From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] SDL2_classic_mixer: defer to SDL2.sdlLibs
Date: Wed, 14 May 2025 21:38:40 +0000
Message-ID: <407174.patch.32e84d4aad91@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/32e84d4aad919d2ddd7378ca065efa82da012c98
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic_mixer/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_classic_mixer/package.nix b/pkgs/by-name/sd/SDL2_classic_mixer/package.nix
index 4aaf22b7cd6e..87ae38a2491d 100644
--- a/pkgs/by-name/sd/SDL2_classic_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic_mixer/package.nix
@@ -1,11 +1 @@
-{
-  SDL2_mixer,
-  SDL2_classic,
-}:
-
-(SDL2_mixer.override {
-  SDL2 = SDL2_classic;
-}).overrideAttrs
-  {
-    pname = "SDL2_classic_mixer";
-  }
+{ SDL2_classic }: SDL2_classic.sdlLibs.SDL2_mixer
