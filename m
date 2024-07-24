From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow specifying FirewallMark mask
Date: Wed, 24 Jul 2024 21:48:23 +0000
Message-ID: <329262.rc1690495105@nixpkgs.nixlore.dev>
In-Reply-To: <329262.patch.8b4cd01f9081@nixpkgs.nixlore.dev>
References: <329262@nixpkgs.nixlore.dev> <329262.patch.8b4cd01f9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329262#discussion_r1690495105
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -156,6 +160,23 @@ in rec {
> [...]
> 
> +  assertRangeWithOptionalMask = name: min: max: group: attr:
> +    if (attr ? ${name}) then
> +      if isInt attr.${name} then
> +        assertRange name min max group attr
> +      else if isString attr.${name} then
> +        let
> +          fields = match "([0-9]+)(/([0-9]+))?" attr.${name};

Could this be made to also support the hex notation? These can be really handy when specifying bitmasks, and is supported by systemd
