From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Wed, 05 Feb 2025 19:02:15 +0000
Message-ID: <379411.rc1943517962@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941879390@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941879390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1943517962
X-GitHub-Login: MattSturgeon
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

> If you'd like to follow up on this, that would be great.
>
> [...]
>
> I would love to come back to this once the NixOS modules are ready for it - and if you can push this side, I'm more than happy to help you whereever I can.

Awesome 😎

> I think it would also be great to have some kind of readonly `config.nixpkgs.<something>`, which bundles all the `system`, `localSystem`, `crossSystem`, `hostPlatform` and `buildPlatform` inputs in one place. This can then be easily passed on instead of accessing `rawValue` for everything manually.

As outlined in https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637765221, I think this is better handled in pkgs/top-level rather than the nixpkgs module. The reason being when we want to "pass on" platform input, we usually want to do so for whichever `pkgs` is actually in use; not necessarily the one being configured by the nixpkgs module.

Perhaps internal un-elaborated options could be useful for avoiding the `apply` without hacks though, but still I'm uneasy about them being used externally to "pass on" the input values, for the reasons outlined above.
