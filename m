From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] rocmPackages_6: don't zstd compress composable_kernel
Date: Sat, 22 Feb 2025 05:55:57 +0000
Message-ID: <384159.patch.875d697a38a5@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/875d697a38a574cec223c4fb524ee6b04687ec3a
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../development/rocm-modules/6/composable_kernel/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index 6ae723952e70..5c2334651041 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -155,10 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall =
-    ''
-      zstd --rm $out/lib/libdevice_*_operations.a
-    ''
-    + lib.optionalString buildTests ''
+    lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/test_* $test/bin
     ''
