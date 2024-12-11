From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Wed, 11 Dec 2024 00:22:10 +0000
Message-ID: <363633.rc1879129106@nixpkgs.nixlore.dev>
In-Reply-To: <363633.patch.9d241e025d3c@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.patch.9d241e025d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1879129106
X-GitHub-Login: stepbrobd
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

```nix
nix-repl> lib.platforms.darwin
[
  "x86_64-darwin"
  "i686-darwin"
  "aarch64-darwin"
  "armv7a-darwin"
]
```

I don't think bartender supports i686-darwin and armv7a-darwin
