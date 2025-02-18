From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: remove IFD
Date: Tue, 18 Feb 2025 22:32:32 +0000
Message-ID: <382944.rc1960684676@nixpkgs.nixlore.dev>
In-Reply-To: <382944.rc1960017147@nixpkgs.nixlore.dev>
References: <382944@nixpkgs.nixlore.dev> <382944.rc1960017147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382944#discussion_r1960684676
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

Simplified it a bit further. I think it’s fine to just provide hex‐encoded components.

But I’ll leave the decision up to you. I am fine with accepting either.
