From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cope: 0-unstable-2024-03-27 -> 0-unstable-2025-06-20
Date: Tue, 10 Jun 2025 07:07:17 +0000
Message-ID: <414717.rc2137084790@nixpkgs.nixlore.dev>
In-Reply-To: <414717.patch.6056d264beff@nixpkgs.nixlore.dev>
References: <414717@nixpkgs.nixlore.dev> <414717.patch.6056d264beff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414717#discussion_r2137084790
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
> @@ -25,11 +25,13 @@ perlPackages.buildPerlPackage {
> [...]
> -    mkdir -p $out/bin
> -    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/bin/
> +    mkdir -p $out/bin $out/libexec
> +    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/libexec/
>      rm -r $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto
> +    # replace cope with a new cope
> +    cp $src/new-cope $out/bin/cope
> +    cp -f $src/new-cope $out/libexec/cope

What are you trying to achieve here? How will `$out/libexec/cope` or `$out/bin/bin-cope/cope` be consumed?
