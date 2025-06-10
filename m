From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Tue, 10 Jun 2025 07:52:15 +0000
Message-ID: <415434.rc2137171198@nixpkgs.nixlore.dev>
In-Reply-To: <415434.patch.c2ffd1f4a80e@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev> <415434.patch.c2ffd1f4a80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#discussion_r2137171198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -154,14 +154,21 @@ else
> [...]
>  
> -          for d in $(grep -Poz "dynamic-library-dirs:\s*\K .+\n" $packageConfDir/*|awk '{print $2}'|sort -u); do
> -            find "$d" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
> +          for dynamicLibraryDir in $(echo "''${dynamicLibraryDirs[@]}" | tr ' ' '\n' | sort -u); do
> +            if [[ -e "$dynamicLibraryDir" ]]; then
> +              echo "Linking $dynamicLibraryDir/*.dylib from $dynamicLinksDir"
> +              find "$dynamicLibraryDir" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
> +            fi

I think we should **not** check whether the directory exists here. This is the kind of fix that was suggested in #414242 and I'd still argue that it would hide other brokenness. We should be able to assume that those directories exist, once we resolve `pkgroot` correctly.
