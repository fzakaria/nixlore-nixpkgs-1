From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 14 Aug 2024 13:51:49 +0000
Message-ID: <287852.rc1716972710@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1716972710
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,128 @@
> [...]
> +          appendToVar wrapperArgs --prefix LD_LIBRARY_PATH : \
> +              ${lib.makeLibraryPath finalAttrs.extraLibs}
> +        '')
> +        + ''
> +          mkdir -p "$out/bin"
> +          makeWrapper "$out/lib/factor/$vocabBaseName/$vocabBaseName" "$out/bin/${finalAttrs.binName}" \
> +            --prefix PATH : ${lib.makeBinPath finalAttrs.extraPaths} \
> +            $wrapperArgs

```suggestion
            "''${makeWrapperArgs[@]}"
```
