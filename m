From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Wed, 11 Dec 2024 00:27:14 +0000
Message-ID: <363633.rc1879133607@nixpkgs.nixlore.dev>
In-Reply-To: <363633.rc1879129106@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.rc1879129106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1879133607
X-GitHub-Login: 4evy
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

Yea, but on nix search page it just shows x86 and arch64 only, plus there's no modern Apple PC devices that have these architectures...

This is more for syntax sugar than anything else
