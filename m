From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Wed, 11 Dec 2024 17:11:56 +0000
Message-ID: <363633.rc1880591065@nixpkgs.nixlore.dev>
In-Reply-To: <363633.rc1879129106@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.rc1879129106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1880591065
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

Idk if there's any convention, but from a POV, it's "cleaner" to have `lib.platforms.darwin`. As well, it's impossible to run Nix on `armv7a-darwin` (32-bit iPhones?) or `i686-darwin` (OS X 10.3?), so it's impossible to have a situation where someone will be trying to build Bartender on those platforms.
