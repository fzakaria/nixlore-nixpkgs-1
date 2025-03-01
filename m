From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] xdg-desktop-portal-cosmic: replace `rec` with `finalAttrs`
Date: Sat, 01 Mar 2025 20:18:25 +0000
Message-ID: <386198.patch.da351bad71ae@nixpkgs.nixlore.dev>
In-Reply-To: <386198@nixpkgs.nixlore.dev>
References: <386198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386198/commits/da351bad71ae559e614d5ddba5ba9ed525246508
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 763f2af42921..24ff66d7fc0c 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -13,20 +13,20 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-cosmic";
   version = "1.0.0-alpha.6";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "xdg-desktop-portal-cosmic";
-    tag = "epoch-${version}";
+    tag = "epoch-${finalAttrs.version}";
     hash = "sha256-ymBmnSEXGCNbLTIVzHP3tjKAG0bgvEFU1C8gnxiow98=";
   };
 
   env = {
     VERGEN_GIT_COMMIT_DATE = "2025-02-20";
-    VERGEN_GIT_SHA = src.rev;
+    VERGEN_GIT_SHA = finalAttrs.src.rev;
   };
 
   useFetchCargoVendor = true;
@@ -81,4 +81,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "xdg-desktop-portal-cosmic";
     platforms = lib.platforms.linux;
   };
-}
+})
