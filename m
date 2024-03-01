From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:29:31 +0000
Message-ID: <287852.rc1509637626@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509637626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,146 @@
> [...]
> +    wrapProgram "$out/lib/factor/factor" --argv0 factor \
> +        --set FACTOR_LD_SO_CACHE "$out/lib/factor/ld.so.cache" \
> +        $wrapperArgs
> +    mv $out/lib/factor/factor.image $out/lib/factor/.factor-wrapped.image
> +    cp $out/lib/factor/factor $out/bin/
> +
> +    # Emacs fuel expects the image being named `factor.image` in the factor base dir
> +    (cd $out/lib/factor; ln -s .factor-wrapped.image factor.image)

```suggestion
    ln -rs $out/lib/factor/.factor-wrapped.image $out/lib/factor/factor.image
```
