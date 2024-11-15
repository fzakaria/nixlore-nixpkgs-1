From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.aarch64-android-prebuilt
Date: Fri, 15 Nov 2024 20:38:23 +0000
Message-ID: <355543.rc1844446686@nixpkgs.nixlore.dev>
In-Reply-To: <355543.rc1838880877@nixpkgs.nixlore.dev>
References: <355543@nixpkgs.nixlore.dev> <355543.rc1838880877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355543#discussion_r1844446686
X-GitHub-Login: Artturin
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

These errors have to be in the commit msg
