From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: remove IFD
Date: Tue, 18 Feb 2025 22:25:05 +0000
Message-ID: <382944.rc1960677644@nixpkgs.nixlore.dev>
In-Reply-To: <382944.rc1960017147@nixpkgs.nixlore.dev>
References: <382944@nixpkgs.nixlore.dev> <382944.rc1960017147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382944#discussion_r1960677644
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -129,17 +128,21 @@ let
> [...]
> +    else if isIpv6Localhost then
> +      "{0,0,0,0,0,0,0,1}"
> +    else
> +      let
> +        inherit (lib.network.ipv6.fromString addr) address;
> +        parsed = lib.map (x: if x != "0" then "16#${x}" else x) (lib.splitString ":" address);
> +      in
> +      "{${lib.concatStringsSep "," parsed}}";

> also the match is not running against any data`lib.match "^[0-9]$"` -> `lib.match "^[0-9]$" x`.

oops.

> I wrote some tests for the original parser, https://gist.github.com/isabelroses/29fa2c486be8caf8e126b3c6d368e2e1. I'm noticing your changes cause it to fail. Feel free to correct me if I'm wrong.

I don’t think it is necessary to exactly reproduce the original parser’s behaviour. I just did a few tests (`nix shell nixpkgs#elixir -c iex` is quite handy to play around with Elixir) and it looks like it doesn’t really care about whether the individual components are provided in hexadecimal or decimal.

I am a bit confused about the `16#…` notation, because the `#` is interpreted as a comment marker by iex, but using a `0x` prefix works fine.
