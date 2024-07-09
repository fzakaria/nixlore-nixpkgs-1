From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Tue, 09 Jul 2024 05:54:18 +0000
Message-ID: <319308.rc1669774041@nixpkgs.nixlore.dev>
In-Reply-To: <319308.rc1636525601@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev> <319308.rc1636525601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#discussion_r1669774041
X-GitHub-Login: fpletz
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

@emilylange Are you sure this is actually the case? As per [RFC 3484](https://www.ietf.org/rfc/rfc3484.txt) section 10.3:

> The default policy table gives IPv6 addresses higher precedence than IPv4 addresses.  This means that applications will use IPv6 in preference to IPv4 when the two are equally suitable.

Both should be equally suitable as per section 3.2 since private IPv4 ranges are treated as site-local - the same as the ULA prefix - and an address of the same prefix is assigned to an interface or there is a route that matches the destination.

I investigated this since the described behavior in general seemed a bit odd to me and didn't match the default configuration of `gai.conf`. I believe that IPv6 will always be preferred if a suitable IPv6 address/route is available since the IPv6 mapped IPv4 address prefix `::ffff:0:0/96` has the lowest precedence:

```
      Prefix        Precedence Label
      ::1/128               50     0
      ::/0                  40     1
      2002::/16             30     2
      ::/96                 20     3
      ::ffff:0:0/96         10     4
```
