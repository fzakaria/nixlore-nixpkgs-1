From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 08:57:46 +0000
Message-ID: <326430.rc1680692108@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1679889039@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1679889039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1680692108
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declaration-positions.nix b/lib/tests/modules/declaration-positions.nix
> @@ -27,23 +25,25 @@ assert builtins.unsafeGetAttrPos "a" (discardPositions { a = true; }) == null;
>      }
>    ];
>  
> -  options.nested.nestedLine30 = lib.mkOption {
> -    type = lib.types.int;
> -  };
> +  options.nested.nestedLine30 = lib.mkOption { type = lib.types.int; };

I figured it might not be as bad.

Sometimes I start out with only a `description` or only a `type` if it's more "technical" like testing or trying something out.
I do anticipate the other attrs, which is why this stood out to me.
