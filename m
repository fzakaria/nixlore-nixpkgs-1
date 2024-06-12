From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Wed, 12 Jun 2024 14:36:10 +0000
Message-ID: <319308.rc1636594471@nixpkgs.nixlore.dev>
In-Reply-To: <319308.rc1636525601@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev> <319308.rc1636525601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#discussion_r1636594471
X-GitHub-Login: emilylange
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

Using a GUA (here: the range reserved for documentation purposes) instead of a ULA has the benefit that IPv6 takes precedence over IPv4 when using `libc`'s `getaddrinfo`.

See [`gia.conf(5)`](https://man.archlinux.org/man/core/man-pages/gai.conf.5.en) and [`getaddrinfo(3)`](https://man.archlinux.org/man/getaddrinfo.3.en).
