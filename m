From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Thu, 03 Apr 2025 21:46:39 +0000
Message-ID: <380342.rc2027784552@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc2027767768@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc2027767768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r2027784552
X-GitHub-Login: wolfgangwalther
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

> EDIT: actually, I think I oversimplified this in my head. Since `override` usually isn't part of `allArgs`, I believe it should chain correctly. At lease, up until the point when an elaborated system is supplied to `override`.
> I think I'll need to experiment in the repl to verify my thought process here.

I'd think so, too - because I have quite a few tests chaining things (which is the whole point of this PR!), so I assume it does work correctly.
