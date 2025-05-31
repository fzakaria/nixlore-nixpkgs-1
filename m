From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monero: add an option to use ip ban-list
Date: Sat, 31 May 2025 10:14:28 +0000
Message-ID: <412522.rc2117678435@nixpkgs.nixlore.dev>
In-Reply-To: <412522.rc2117627031@nixpkgs.nixlore.dev>
References: <412522@nixpkgs.nixlore.dev> <412522.rc2117627031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412522#discussion_r2117678435
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -64,6 +68,23 @@ in
>          '';
>        };
>  
> +      banlist.enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

I don't quite agree with the recommendation itself[^1], but regardless, If this is really necessary why should NixOS configure this and not upstream? The url you proposed also doesn't look official, and this is more problematic.

[^1]: A motivated and well-funded actor can obtain practically unlimited IP addresses and circumvent a banlist faster than it can be maintained through this rather primitive mechanism.
