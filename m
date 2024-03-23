From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] rocmPackages.rocblas: do not build for gfx1012, gfx940, and gfx 941 GPU targets
Date: Sat, 23 Mar 2024 15:47:00 +0000
Message-ID: <298388.patch.32b9f37d5782@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388/commits/32b9f37d57826364db0bc579ee75fa82af1fd623
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/rocblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index 9dfa8636f120..6bfb76532263 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -29,7 +29,7 @@
 , tensileSepArch ? false
 , tensileLazyLib ? false
 , tensileLibFormat ? "msgpack"
-, gpuTargets ? [ "all" ]
+, gpuTargets ? [ "gfx900;gfx906:xnack-;gfx908:xnack-;gfx90a:xnack+;gfx90a:xnack-;gfx942;gfx1010;gfx1030;gfx1100;gfx1101;gfx1102" ]
 }:
 
 stdenv.mkDerivation (finalAttrs: {
