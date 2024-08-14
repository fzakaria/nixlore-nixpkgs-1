From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 14 Aug 2024 13:57:06 +0000
Message-ID: <287852.rc1716982074@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1716982074
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,165 @@
> [...]
> +          echo " $(basename $l) (libc6,x86-64) => $l";
> +        done)> $out/lib/factor/ld.so.cache
> +
> +      # Create a wrapper in bin/ and lib/factor/
> +      wrapProgram "$out/lib/factor/factor" \
> +        --argv0 factor \
> +        --set FACTOR_LD_SO_CACHE "$out/lib/factor/ld.so.cache" \
> +        $wrapperArgs

```suggestion
        "''${makeWrapperArgs[@]}"
```
