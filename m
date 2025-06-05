From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xtensor: remove with lib
Date: Thu, 05 Jun 2025 18:53:18 +0000
Message-ID: <414307.patch.ab0c637472e6@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307/commits/ab0c637472e6e406ffe16f0fdafe04e3e2140320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtensor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
index 6a83fd42353a..9daa6659a6f8 100644
--- a/pkgs/by-name/xt/xtensor/package.nix
+++ b/pkgs/by-name/xt/xtensor/package.nix
@@ -48,11 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   checkTarget = "xtest";
 
-  meta = with lib; {
+  meta = {
     description = "Multi-dimensional arrays with broadcasting and lazy computing";
     homepage = "https://github.com/xtensor-stack/xtensor";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ cpcloud ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cpcloud ];
+    platforms = lib.platforms.all;
   };
 })
