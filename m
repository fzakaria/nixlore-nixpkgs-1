From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 17:35:13 +0000
Message-ID: <385143.rc2106262478@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2106245486@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2106245486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106262478
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1082,6 +1082,15 @@ let
> [...]
> +        name = "extensionFunction";
> +        description = "extension function";
> +        check = lib.isFunction;
> +        # A more capable function is possible, see
> +        # https://github.com/NixOS/nixpkgs/issues/215486
> +        merge = lib.mergeOneOption;
> +      };
> +

I think I answered that in my answer to your first comment too. Same as the options linking, if this is the only thing blocking merging I'll do it; but considering the fact that last time I finished "fixing the only thing that blocked merging" I'll wait for a signal that this can land before making further efforts on the code part. For example if the thumbs up go up in the first post, or if people who previously voiced negative opinions voice positive opinions.
