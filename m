From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.aarch64-android-prebuilt
Date: Tue, 12 Nov 2024 22:39:59 +0000
Message-ID: <355543.rc1838880877@nixpkgs.nixlore.dev>
In-Reply-To: <355543.patch.f08bf9d01a17@nixpkgs.nixlore.dev>
References: <355543@nixpkgs.nixlore.dev> <355543.patch.f08bf9d01a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355543#discussion_r1838880877
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -285,7 +285,7 @@ let
>      # https://gitlab.haskell.org/ghc/ghc/-/issues/22081
>      ++ lib.optional enableDwarf elfutils
>      ++ lib.optional (!enableNativeBignum) gmp
> -    ++ lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows && !targetPlatform.isGhcjs) libiconv;
> +    ++ lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows && !targetPlatform.isGhcjs && !targetPlatform.useAndroidPrebuilt) libiconv;

Otherwise
```
$ nix-build -A pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc910.primitive
...
aarch64-unknown-linux-android-ld: error: attempted static link of dynamic object /nix/store/dc4sk70a32x7qzvqr81rq9036cslrlw3-libiconv-aarch64-unknown-linux-android-1.17/lib/libiconv.so
<no location info>: error:
    `aarch64-unknown-linux-android-ld' failed in phase `Merge objects'. (Exit code: 1)
```
