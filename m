From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add NFTSet related options
Date: Tue, 06 Aug 2024 23:43:17 +0000
Message-ID: <332777.rc1706218373@nixpkgs.nixlore.dev>
In-Reply-To: <332777.patch.c5cd3c2bc399@nixpkgs.nixlore.dev>
References: <332777@nixpkgs.nixlore.dev> <332777.patch.c5cd3c2bc399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332777#discussion_r1706218373
X-GitHub-Login: philiptaron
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

Tell me about the first split on space. What's going on there? I didn't see that in the documentation. I expected a split on `:` only.

The docs say:
> The names of tables and sets must conform to lexical restrictions of NFT table names

The source says this:

https://github.com/systemd/systemd/blob/af1a6db58fde8f64edcf7d27e1f3b636c999934c/src/basic/parse-util.c#L792-L809

Two links:
- https://bugzilla.netfilter.org/show_bug.cgi?id=1175
- https://www.netfilter.org/projects/nftables/manpage.html

The way they interpret it is that the name:
1. Begins with an alphabetical character
2. Rest of characters are alphabetical, digit, or '/', '\\', '_', '.'
3. Is 31 characters or less

In my view, this is a split on `:`, followed by a regex match for the second two fields.

See: https://github.com/systemd/systemd/commit/fc289dd0ad4
