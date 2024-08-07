From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add NFTSet related options
Date: Wed, 07 Aug 2024 02:03:12 +0000
Message-ID: <332777.rc1706289137@nixpkgs.nixlore.dev>
In-Reply-To: <332777.rc1706218373@nixpkgs.nixlore.dev>
References: <332777@nixpkgs.nixlore.dev> <332777.rc1706218373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332777#discussion_r1706289137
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

I think irrespective of the validity of a single whitespace separated list, it may be better to force the list style definition as in
```nix
NFTSet = [
  "address:inet:mytable:myset
  "address:inet:mytable:myset2'
];
```
I was trying to go overboard with accepting whatever systemd does, but it's probably better to start off more restrictive.
