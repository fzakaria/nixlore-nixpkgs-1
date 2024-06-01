From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: make packages configurable
Date: Sat, 01 Jun 2024 23:42:10 +0000
Message-ID: <300751.rc1623298172@nixpkgs.nixlore.dev>
In-Reply-To: <300751.rc1623271741@nixpkgs.nixlore.dev>
References: <300751@nixpkgs.nixlore.dev> <300751.rc1623271741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300751#discussion_r1623298172
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -1,40 +1,85 @@
> [...]
> +    isBool
> +    isString toString
> +    concatStringsSep
> +    attrNames
> +    listToAttrs
> +    ;
> +
> +  inherit (lib)

Just for the ones that don't get used often, or for every invocation of a function in `lib`? If it's the former, then what's the threshold?
