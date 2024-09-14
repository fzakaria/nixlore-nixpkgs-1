From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libtool: Only use special `stdenv` when necessary
Date: Sat, 14 Sep 2024 17:09:07 +0000
Message-ID: <341882.patch.c91d8805f882@nixpkgs.nixlore.dev>
In-Reply-To: <341882@nixpkgs.nixlore.dev>
References: <341882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341882/commits/c91d8805f882555c9992c3abc48389ef1c0a52db
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this there's infinite recursion in `dxvk`.
---
 pkgs/development/tools/misc/libtool/libtool2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index 82ad06002d6b..bebe678802d0 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -19,7 +19,7 @@
 # `or` is because when cross-compiling `pkgsHostTarget.targetPackages.stdenv` will only have `cc`
 
 let
-  mkDerivation = if stdenv.hostPlatform.isDarwin then stdenv.mkDerivation else pkgsHostTarget.targetPackages.stdenv.mkDerivation or pkgsHostTarget.stdenv.mkDerivation;
+  mkDerivation = if (stdenv.buildPlatform != stdenv.hostPlatform) then pkgsHostTarget.targetPackages.stdenv.mkDerivation or pkgsHostTarget.stdenv.mkDerivation else stdenv.mkDerivation;
 in
 
 mkDerivation rec {
