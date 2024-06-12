From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Wed, 12 Jun 2024 14:02:38 +0000
Message-ID: <319308.rc1636525601@nixpkgs.nixlore.dev>
In-Reply-To: <319308.patch.c6f6c282181d@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev> <319308.patch.c6f6c282181d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#discussion_r1636525601
X-GitHub-Login: SuperSandro2000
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

We should probably use a range from fc00::/7 instead of the documentation range
