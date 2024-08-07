From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add NFTSet related options
Date: Wed, 07 Aug 2024 01:54:03 +0000
Message-ID: <332777.rc1706284179@nixpkgs.nixlore.dev>
In-Reply-To: <332777.rc1706218373@nixpkgs.nixlore.dev>
References: <332777@nixpkgs.nixlore.dev> <332777.rc1706218373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332777#discussion_r1706284179
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -169,6 +172,30 @@ in rec {
>      optional (attr ? ${name} && !isInt attr.${name})
>        "Systemd ${group} field `${name}' is not an integer";
>  
> +  assertNftSet = name: group: attr:
> +    let
> +      defs = map (splitString ":") (filter (x: x != "") (splitString " " attr.${name}));

`This option expects a whitespace separated list of NFT set definitions. Each definition consists of a colon-separated tuple of source type (one of "address", "prefix" or "ifindex"), NFT address
           family (one of "arp", "bridge", "inet", "ip", "ip6", or "netdev"), table name and set name.`

I haven't tested everything yet, but this seemed to imply that you can put multiple definitions on one line e.g.
```
NFTSet=address:inet:mytable:myset address:inet:mytable:myset2
```
If it's not the case I'll remove it.

I wasn't sure about checks on the length. With the nftables tools I seem to be able to create very long set names despite apparent checks on `IPSET_MAXNAMELEN` in the kernel. It appears that you found limits in systemd though.
