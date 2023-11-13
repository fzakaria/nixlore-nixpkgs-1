From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.pthread: mark as broken on darwin
Date: Mon, 13 Nov 2023 20:09:36 +0000
Message-ID: <267288.patch.c388aff461ea@nixpkgs.nixlore.dev>
In-Reply-To: <267288@nixpkgs.nixlore.dev>
References: <267288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267288/commits/c388aff461ead6174fb2b1f2888e0ee0b5c38cda
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Preprocessing library for pthread-0.2.1..
compiling dist/build/System/Posix/Thread_hsc_make.c failed (exit code 1)
rsp file was: "dist/build/System/Posix/hsc2hscall43249-0.rsp"
command was: /nix/store/sa6hywsm1mqfyd1xakyzv4ljjsb3hawh-clang-wrapper-11.1.0/bin/clang -c dist/build/System/Posix/Thread_hsc_make.c -o dist/build/System/Posix/Thread_hsc_make.o --target=arm64-apple-darwin --target=arm64-apple-darwin --target=arm64-apple-darwin -F/nix/store/bd2l2sf1wh63cbc4g0ma30ryq0026kxz-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -D__GLASGOW_HASKELL__=904 -Ddarwin_BUILD_OS=1 -Daarch64_BUILD_ARCH=1 -Ddarwin_HOST_OS=1 -Daarch64_HOST_ARCH=1 -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -Idist/build/autogen -Idist/build/global-autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/base-4.17.2.0/include -I/nix/store/agw6nf5hcmsyaihi80cyxj975iqwkrk8-gmp-with-cxx-6.3.0-dev/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/ghc-bignum-1.3/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/rts/include -I/nix/store/m2ci1q4vy264dp2j7fj0rd847k2gs4y4-libffi-3.4.4-dev/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/include/
error: Thread.hsc:59:5: error: operand of type 'double' cannot be cast to a pointer type
    hsc_type (pthread_t);
    ^~~~~~~~~~~~~~~~~~~~
/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/template-hsc.h:70:20: note: expanded from macro 'hsc_type'
    if ((t)(int)(t)1.4 == (t)1.4)                           \
                   ^~~
Thread.hsc:59:5: error: operand of type 'double' cannot be cast to a pointer type
    hsc_type (pthread_t);
    ^~~~~~~~~~~~~~~~~~~~
/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/template-hsc.h:70:30: note: expanded from macro 'hsc_type'
    if ((t)(int)(t)1.4 == (t)1.4)                           \
                             ^~~
2 errors generated.
```

Fails on `double` -> `pthread_t` in generated C code. Maybe there's some
CFLAG that can make it work but not exactly clear if that'd be a safe
choice without closer knowledge of the cast intent.

Let's mark package as broken on darwin for now.

ZHF: #265948
---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 005dfd53a42e..e2b869e19ebd 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -243216,6 +243216,7 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Bindings for the pthread library";
        license = lib.licenses.bsd3;
+       badPlatforms = lib.platforms.darwin;
      }) {};
 
   "ptr" = callPackage
