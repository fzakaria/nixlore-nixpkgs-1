From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] SDL2_classic_image: defer to SDL2.sdlLibs
Date: Wed, 14 May 2025 21:38:39 +0000
Message-ID: <407174.patch.51516772fae2@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/51516772fae280dd1183ee299610a369c40dfec4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic_image/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_classic_image/package.nix b/pkgs/by-name/sd/SDL2_classic_image/package.nix
index 6a6f58fc573a..650593394f56 100644
--- a/pkgs/by-name/sd/SDL2_classic_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic_image/package.nix
@@ -1,13 +1,5 @@
 {
-  SDL2_image,
   SDL2_classic,
-  enableSTB ? true,
+  enableSTB ? null,
 }:
-
-(SDL2_image.override {
-  SDL2 = SDL2_classic;
-  inherit enableSTB;
-}).overrideAttrs
-  {
-    pname = "SDL2_classic_image";
-  }
+if enableSTB == null then SDL2_classic.sdlLibs.SDL2_image else SDL2_classic.sdlLibs.SDL2_image.override { }
