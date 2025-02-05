From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Wed, 05 Feb 2025 18:36:56 +0000
Message-ID: <379411.rc1943475796@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941879390@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941879390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1943475796
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -213,13 +243,25 @@ in
> [...]
> +          };
> +        in
> +        # If equivalent to `hostPlatform`, make it actually identical so that `==` can be used
> +        # See https://github.com/NixOS/nixpkgs/issues/278001
> +        if lib.systems.equals elaborated.hostPlatform elaborated.buildPlatform then
> +          cfg.hostPlatform
> +        else
> +          buildPlatform;

If you'd like to follow up on this, that would be great.

I won't push this myself for now, because as outlined in https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637690579... I never really intended to work on the NixOS modules :D. I was dragged into this by accident.

The pkgs/top-level is on hold for now, because:
- we need a deprecation phase for the nixos module (especially about passing elaborated systems)
- we can't do the package set composability without having finished the deprecation phase

I would love to come back to this once the NixOS modules are ready for it - and if you can push this side, I'm more than happy to help you whereever I can.
