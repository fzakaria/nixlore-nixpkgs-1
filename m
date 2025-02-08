From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 14:44:54 +0000
Message-ID: <380342.rc1947837871@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947836296@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947836296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947837871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -421,6 +421,8 @@ let
>            isNoStdTarget =
>              any (t: hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
>          };
> +      } // {
> +        override = allArgs.override or (newArgs: elaborate (allArgs // newArgs));

Hm. Interesting. Here's my thoughts:
- I don't really like the "magic" that's involved here, because we rely on override being overwritten via `args`, but that's just not clear at all. Being explicit is better here, I think.
- Earlier, I resisted the temptation to do the exact opposite: I think we seriously need to consider moving `canExecute` (and all other functions) way down, **after** `// args`.

There is actually a number of things that can be done that way, where `args` should never "win". All those "read only" fields, that we discussed earlier. We'd just... hit the end of the road at some point, before we can fix all of that, because of the `libc` example I gave in https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1941906156.

So indeed, I would like to keep it in that place, and also explicitly add the `equals` and `nonEquals` just like you do in #380005.
