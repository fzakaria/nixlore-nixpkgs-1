From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shantell-sans: init at 1.011
Date: Wed, 13 Nov 2024 09:02:58 +0000
Message-ID: <355623.rc1839785767@nixpkgs.nixlore.dev>
In-Reply-To: <355623.patch.01202b0aab15@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev> <355623.patch.01202b0aab15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623#discussion_r1839785767
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')
> +
> +    install -D -t $out/share/fonts/truetype/ "$(find $src -type f -name '*.ttf')"
> +    mv $out/share/fonts/truetype/"ShantellSans[BNCE,INFM,SPAC,ital,wght].ttf" $out/share/fonts/truetype/Shantell_Sans_Variable.ttf
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')

    install -D -t $out/share/fonts/truetype/ "$(find $src -type f -name '*.ttf')"
    mv $out/share/fonts/truetype/"ShantellSans[BNCE,INFM,SPAC,ital,wght].ttf" $out/share/fonts/truetype/Shantell_Sans_Variable.ttf
    runHook postInstall
  '';
```
