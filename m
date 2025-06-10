From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Tue, 10 Jun 2025 07:49:36 +0000
Message-ID: <415434.rc2137165891@nixpkgs.nixlore.dev>
In-Reply-To: <415434.patch.c2ffd1f4a80e@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev> <415434.patch.c2ffd1f4a80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#discussion_r2137165891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -154,14 +154,21 @@ else
> [...]
> -            find "${bootLibDir}" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
> -          fi
> +          dynamicLibraryDirs=("${bootLibDir}")
> +
> +          for pkg in $($out/bin/ghc-pkg list --simple-output); do
> +            for dynamicLibraryDir in $($out/bin/ghc-pkg --simple-output field "$pkg" dynamic-library-dirs); do
> +              dynamicLibraryDirs+=("$dynamicLibraryDir")
> +            done

Can this be something like this instead?

```suggestion
            for dynamicLibraryDir in ; do
              dynamicLibraryDirs+=($($out/bin/ghc-pkg --simple-output field "$pkg" dynamic-library-dirs))
            done
```

This will not handle spaces in paths properly - but those are replaced with `\n` below anyway. So this should be the same, without the need to have the `tr` below?
