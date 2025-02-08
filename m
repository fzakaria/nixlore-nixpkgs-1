From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 14:53:33 +0000
Message-ID: <380342.rc1947838988@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947836296@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947836296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947838988
X-GitHub-Login: MattSturgeon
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

> I think we seriously need to consider moving `canExecute` (and all other functions) way down, **after** `// args`

Good point. I guess `override` is one of the few(?) attrs where `args` _should_ win.



> Being explicit is better here, I think.

I figured I'd propose the simpler impl, but I agree with your perspective.

Relying on `//args` could easily be broken by future refactoring; it wouldn't be obvious that `args` preserving its `override` attr was intended; etc.

Therefore I agree. More explicit, more better :grin:
