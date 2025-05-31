From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monero: add an option to use ip ban-list
Date: Sat, 31 May 2025 10:38:53 +0000
Message-ID: <412522.rc2117694499@nixpkgs.nixlore.dev>
In-Reply-To: <412522.rc2117627031@nixpkgs.nixlore.dev>
References: <412522@nixpkgs.nixlore.dev> <412522.rc2117627031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412522#discussion_r2117694499
X-GitHub-Login: surfaceflinger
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

> why should NixOS configure this and not upstream

Probably because it depends on a centralized banlist and picking its source for users wouldn't be appropriate upstream.

There's also [this PR](https://github.com/monero-project/monero/pull/7935) which would group peers by ASNs instead of subnets so bad actors would need to have access to lots of networks which is harder to achieve.

> A motivated and well-funded actor can obtain practically unlimited IP addresses and circumvent a banlist faster than it can be maintained through this rather primitive mechanism.

That's true but for now all these nodes are grouped in few ASNs + [it's apparently possible to fingerprint them](https://github.com/monero-project/research-lab/issues/126#issuecomment-2450642829) so I'd assume that these lists are fairly complete
