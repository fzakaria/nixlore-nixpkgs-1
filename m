From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Thu, 03 Apr 2025 21:29:02 +0000
Message-ID: <380342.rc2027767768@nixpkgs.nixlore.dev>
In-Reply-To: <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r2027767768
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -534,6 +534,9 @@ let
>                "-uefi"
>              ];
>            };
> +        }
> +        // {
> +          override = allArgs.override or (newArgs: elaborate (allArgs // newArgs));

Does this work as intended when chained?

E.g.
```nix
(
  (
    lib.systems.elaborate "x86_64-linux"
  ).override { foo = true; }
).override { bar = true; }
```
Using `lib.pipe`
```nix
lib.pipe "x86_64-linux" [
  lib.systems.elaborate
  (p: p.override { foo = true; })
  (p: p.override { bar = true; })
]
```
In the above example, the "original" `allArgs` is `{ system = "x86_64-linux"; }`, so:
```nix
override = newArgs: { system = "x86_64-linux"; } // newArgs
```
The first time `.override` is used, I belive you'd get `{ system = "x86_64-linux"; } // { foo = true; }`, \
while the second time I think you'd get `{ system = "x86_64-linux"; } // { bar = true; }`.

Notice that the `foo` attr is lost on subsequent uses of `.override`. If `.override` was used a third time, `bar` would also be missing.

EDIT: actually, I think I oversimplified this in my head. Since `override` usually isn't part of `allArgs`, I believe it should chain correctly. At lease, up until the point when an elaborated system is supplied to `override`. \
I think I'll need to experiment in the repl to verify my thought process here.
