From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] haskellPackages.ghc: don't depend on libiconv on android-prebuilt
Date: Sun, 01 Jun 2025 21:38:25 +0000
Message-ID: <413046.patch.f08bf9d01a17@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/f08bf9d01a17accf82f699c8bc1898b6c421cc55
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build of `pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc910.primitive`:
```
aarch64-unknown-linux-android-ld: error: attempted static link of dynamic object /nix/store/dc4sk70a32x7qzvqr81rq9036cslrlw3-libiconv-aarch64-unknown-linux-android-1.17/lib/libiconv.so
<no location info>: error:
    `aarch64-unknown-linux-android-ld' failed in phase `Merge objects'. (Exit code: 1)
```
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f94890b91358..f4f40bec3f22 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -359,7 +359,10 @@ let
     ++ lib.optional enableDwarf elfutils
     ++ lib.optional (!enableNativeBignum) gmp
     ++ lib.optional (
-      platform.libc != "glibc" && !targetPlatform.isWindows && !targetPlatform.isGhcjs
+      platform.libc != "glibc"
+      && !targetPlatform.isWindows
+      && !targetPlatform.isGhcjs
+      && !targetPlatform.useAndroidPrebuilt
     ) libiconv;
 
   # TODO(@sternenseemann): is buildTarget LLVM unnecessary?
