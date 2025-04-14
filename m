From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Openblas: increase NUM_THREADS to 256
Date: Mon, 14 Apr 2025 10:27:10 +0000
Message-ID: <398532.patch.c7ba79d90cf4@nixpkgs.nixlore.dev>
In-Reply-To: <398532@nixpkgs.nixlore.dev>
References: <398532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398532/commits/c7ba79d90cf4674d1de1086012f4cd71d65ee479
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 9a07f5355219..0bc94fcf1a7d 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -231,7 +231,7 @@ stdenv.mkDerivation rec {
       CC = "${stdenv.cc.targetPrefix}${if stdenv.cc.isClang then "clang" else "cc"}";
       PREFIX = placeholder "out";
       OPENBLAS_INCLUDE_DIR = "${placeholder "dev"}/include";
-      NUM_THREADS = 64;
+      NUM_THREADS = 256;
       INTERFACE64 = blas64;
       NO_STATIC = !enableStatic;
       NO_SHARED = !enableShared;
