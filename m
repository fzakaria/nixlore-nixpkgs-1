From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] SDL2_classic_ttf: defer to SDL2.sdlLibs
Date: Wed, 14 May 2025 21:38:41 +0000
Message-ID: <407174.patch.44b6228b1bc1@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/44b6228b1bc16743a23e8a55de875968c0849bc7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic_ttf/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_classic_ttf/package.nix b/pkgs/by-name/sd/SDL2_classic_ttf/package.nix
index 9190cfc7953e..025d107d0f36 100644
--- a/pkgs/by-name/sd/SDL2_classic_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic_ttf/package.nix
@@ -1,11 +1 @@
-{
-  SDL2_ttf,
-  SDL2_classic,
-}:
-
-(SDL2_ttf.override {
-  SDL2 = SDL2_classic;
-}).overrideAttrs
-  {
-    pname = "SDL2_classic_ttf";
-  }
+{ SDL2_classic }: SDL2_classic.sdlLibs.SDL2_ttf
