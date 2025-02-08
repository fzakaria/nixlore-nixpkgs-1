From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 14:32:53 +0000
Message-ID: <380342.rc1947836296@nixpkgs.nixlore.dev>
In-Reply-To: <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947836296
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

nit-picky question:

Would it be better to move `override` up into the same attrs-literal where `canExecute` (etc) is defined?

That'd also avoid needing the `allArgs.override or`, because any `override` present in `args` would have priority and be preserved:

```nix
final = {
  override = newArgs: elaborate (allArgs // newArgs);
  # ... parsed, system, config, canExecute, etc...
} // args # ...
```
