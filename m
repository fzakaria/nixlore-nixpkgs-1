From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] SDL2_image: set strictDeps as true
Date: Mon, 08 Jul 2024 15:51:23 +0000
Message-ID: <325568.patch.7f084a8532ff@nixpkgs.nixlore.dev>
In-Reply-To: <325568@nixpkgs.nixlore.dev>
References: <325568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325568/commits/7f084a8532ffb264473b5f4bb3c3fd51efce5060
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index 20eb05732f9c..73af43bffcfd 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-j0hrv7z4Rk3VjJ5dkzlKsCVc5otRxalmqRgkSCCnbdw=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    SDL2
+    pkg-config
+  ];
 
   buildInputs = [
     SDL2
@@ -59,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature false "imageio")
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   meta = {
