From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 00:58:48 +0000
Message-ID: <326430.rc1680220338@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1679889039@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1679889039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1680220338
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

Oh this is actually an inconsistency in the formatter that should be fixed, because
```nix
  options.nested.nestedLine30 = { type = lib.types.int; };
```

expands to
```nix
  options.nested.nestedLine30 = {
    type = lib.types.int;
  };
```

The same should be done here.

See also [this part of the standard](https://github.com/NixOS/nixfmt/blob/f09ce415c148aa56282252886cf421247a8bcc58/standard.md?plain=1#L1259-L1267)

Edit: https://github.com/NixOS/nixfmt/pull/222
