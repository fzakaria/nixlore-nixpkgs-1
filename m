From: "Gabor Greif" <gabor@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: avoid using user's homedir in `emscripten` configuration
Date: Tue, 17 Sep 2024 21:04:45 +0000
Message-ID: <342640.patch.06caf6738f47@nixpkgs.nixlore.dev>
In-Reply-To: <342640@nixpkgs.nixlore.dev>
References: <342640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342640/commits/06caf6738f475d928fa78e3f9a01fde444de6ac7
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead use a location derived from the build's working directory.
---
 pkgs/development/compilers/emscripten/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 2d94880976d7..0c83ccc72ff9 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
       src = ./0001-emulate-clang-sysroot-include-logic.patch;
       resourceDir = "${llvmEnv}/lib/clang/${lib.versions.major llvmPackages.llvm.version}/";
     })
+    ./0002-no-homedir-config.patch
   ];
 
   buildPhase = ''
