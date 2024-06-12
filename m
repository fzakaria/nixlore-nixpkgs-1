From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Wed, 12 Jun 2024 14:35:16 +0000
Message-ID: <319308.rc1636593019@nixpkgs.nixlore.dev>
In-Reply-To: <319308.rc1636525601@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev> <319308.rc1636525601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#discussion_r1636593019
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -32,10 +32,19 @@ let
> [...]
> +              address = "192.168.${toString i.vlan}.${toString config.virtualisation.test.nodeNumber}";
>                prefixLength = 24;
> -            }];
> +            }
> +          ];
> +          ipv6.addresses = [
> +            {
> +              address = "2001:db8:${toString i.vlan}::${toString config.virtualisation.test.nodeNumber}";

Thanks for your review!
It seems the default configuration prefers ULAs over IPv4 as well, so I don't have a strong opinion on that.
Do you think I should change it right now, or is there a chance we might get another opinion?
