From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 01:30:45 +0000
Message-ID: <326430.rc1680260585@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1679889039@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1679889039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1680260585
X-GitHub-Login: infinisil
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

Though this is actually less prevalent in practice than it looks like here, because as soon as you have at least two attribute values, it will also get expanded. And effectively all options in NixOS have both a `type` and a `description`, which makes two.
