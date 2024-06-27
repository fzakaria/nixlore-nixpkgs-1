From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openblas: support processors with more than 64 cores
Date: Thu, 27 Jun 2024 12:57:11 +0000
Message-ID: <322906.patch.43b8be93671a@nixpkgs.nixlore.dev>
In-Reply-To: <322906@nixpkgs.nixlore.dev>
References: <322906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322906/commits/43b8be93671a0ec1ee914786819bb329587684c3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been done in Debian 4 months ago: https://salsa.debian.org/science-team/openblas/-/commit/01ab0daa96c76cd54780b89ef7426c5dd00e98dd
---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index a7700f442057..7fbfbdb3cb79 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -225,7 +225,7 @@ stdenv.mkDerivation (finalAttrs: {
       CC = "${stdenv.cc.targetPrefix}${if stdenv.cc.isClang then "clang" else "cc"}";
       PREFIX = placeholder "out";
       OPENBLAS_INCLUDE_DIR = "${placeholder "dev"}/include";
-      NUM_THREADS = 64;
+      NUM_THREADS = 128;
       INTERFACE64 = blas64;
       NO_STATIC = !enableStatic;
       NO_SHARED = !enableShared;
