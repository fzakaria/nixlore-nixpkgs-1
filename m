From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.aarch64-android-prebuilt
Date: Sun, 09 Feb 2025 20:04:25 +0000
Message-ID: <355543.rc1948228568@nixpkgs.nixlore.dev>
In-Reply-To: <355543.rc1838881007@nixpkgs.nixlore.dev>
References: <355543@nixpkgs.nixlore.dev> <355543.rc1838881007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355543#discussion_r1948228568
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -54,7 +54,7 @@ in
>  , profilingDetail ? "exported-functions"
>  # TODO enable shared libs for cross-compiling
>  , enableSharedExecutables ? false
> -, enableSharedLibraries ? !stdenv.hostPlatform.isStatic && (ghc.enableShared or false)
> +, enableSharedLibraries ? !stdenv.hostPlatform.isStatic && (ghc.enableShared or false) && !stdenv.hostPlatform.useAndroidPrebuilt

I'd actually note that this problem (`/build` leaking into rpaths` exists in a comment next to the default here. This is not really something we'd expect to be the case forever, a bug somewhere even.
