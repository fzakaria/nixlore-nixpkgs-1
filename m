From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Wed, 11 Dec 2024 20:23:34 +0000
Message-ID: <363633.rc1880892076@nixpkgs.nixlore.dev>
In-Reply-To: <363633.rc1879129106@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.rc1879129106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1880892076
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bartender/package.nix b/pkgs/by-name/ba/bartender/package.nix
> @@ -32,17 +39,37 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> -    maintainers = with lib.maintainers; [ stepbrobd DimitarNestorov ];
> -    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
> +    maintainers = with lib.maintainers; [
> +      stepbrobd
> +      DimitarNestorov
> +    ];
> +    platforms = lib.platforms.darwin;

I'd say this is fine, especially as I don't think anything *technically* stops it? I've also only rarely seen an explicit listing of x86_64/aarch64-darwin

Maybe use [meta.badPlatforms](https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms)?
