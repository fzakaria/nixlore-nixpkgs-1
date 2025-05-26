From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 26 May 2025 01:03:20 +0000
Message-ID: <390706.rc2106369545@nixpkgs.nixlore.dev>
In-Reply-To: <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2106369545
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/clang-root.nix b/pkgs/by-name/ro/root/clang-root.nix
> @@ -0,0 +1,54 @@
> [...]
> +      "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
> +      "-DLLVM_INCLUDE_TESTS=OFF"
> +      "-DLLVM_LINK_LLVM_DYLIB=OFF"
> +      "-DLLVM_MAIN_SRC_DIR=${llvm_18.src}"
> +    ]
> +    ++ lib.optional (
> +      (!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)
> +    ) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include";

This issue is not related to the root version update, but would you mind applying a following change
```diff
diff --git a/pkgs/by-name/ro/root/clang-root.nix b/pkgs/by-name/ro/root/clang-root.nix
index 3048af745063..badd4d493a0a 100644
--- a/pkgs/by-name/ro/root/clang-root.nix
+++ b/pkgs/by-name/ro/root/clang-root.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchgit,
+  apple-sdk,
   cmake,
   git,
   llvm_18,
@@ -48,7 +49,10 @@ stdenv.mkDerivation rec {
       "-DLLVM_LINK_LLVM_DYLIB=OFF"
       "-DLLVM_MAIN_SRC_DIR=${llvm_18.src}"
     ]
-    ++ lib.optional (
-      (!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)
-    ) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include";
+    ++ (
+      if stdenv.hostPlatform.isDarwin then
+        [ "-DC_INCLUDE_DIRS=${apple-sdk.sdkroot}/usr/include" ]
+      else
+        lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
+    );
 }
```
without this, build fails when rootcling will not be finding `#include <assert.h>`.
