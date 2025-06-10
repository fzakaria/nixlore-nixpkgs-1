From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Tue, 10 Jun 2025 07:53:49 +0000
Message-ID: <415434.rc2137174064@nixpkgs.nixlore.dev>
In-Reply-To: <415434.patch.c2ffd1f4a80e@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev> <415434.patch.c2ffd1f4a80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#discussion_r2137174064
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -154,14 +154,21 @@ else
>            # symlinkJoin:
>            rm -f $dynamicLinksDir/*
>  
> -          # Boot libraries are located differently than other libraries since GHC 9.6, so handle them separately.
> -          if [[ -x "${bootLibDir}" ]]; then
> -            find "${bootLibDir}" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
> -          fi
> +          dynamicLibraryDirs=("${bootLibDir}")

I'm confused why we'd still need `bootLibDir` here. Shouldn't this be handled by `ghc-pkg` and resolving `pkgroot` now?
