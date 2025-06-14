From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] explex, explex-nf: init at 0.0.3
Date: Sat, 14 Jun 2025 17:45:53 +0000
Message-ID: <416376.rc2147037895@nixpkgs.nixlore.dev>
In-Reply-To: <416376.patch.5115c305d38d@nixpkgs.nixlore.dev>
References: <416376@nixpkgs.nixlore.dev> <416376.patch.5115c305d38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416376#discussion_r2147037895
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explex-nf/package.nix b/pkgs/by-name/ex/explex-nf/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    install -Dm444 ExplexConsole_NF/*.ttf -t $out/share/fonts/truetype/explex-nf-console
> +    install -Dm444 Explex35Console_NF/*.ttf -t $out/share/fonts/truetype/explex-nf-35console
> +
> +    runHook postInstall
> +  '';
> +  meta = {
> +    description = "Composite font of 0xProto, IBM Plex Sans JP and nerd-fonts";
> +    homepage = "https://github.com/yuru7/Explex";

```suggestion
    homepage = "https://github.com/yuru7/Explex";
    changelog = "https://github.com/yuru7/Explex/releases/tag/v${finalAttrs.version}";
```
Adding `meta.changelog` would be useful for future updates.
Other than that, LGTM.
