From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.aarch64-android-prebuilt
Date: Tue, 10 Jun 2025 23:59:09 +0000
Message-ID: <355543.rc2138940193@nixpkgs.nixlore.dev>
In-Reply-To: <355543.rc1838881007@nixpkgs.nixlore.dev>
References: <355543@nixpkgs.nixlore.dev> <355543.rc1838881007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355543#discussion_r2138940193
X-GitHub-Login: alexfmpe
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

This fell through the cracks. Added a note as part of https://github.com/NixOS/nixpkgs/pull/414317
