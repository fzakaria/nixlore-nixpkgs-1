From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Wed, 05 Feb 2025 17:47:28 +0000
Message-ID: <379411.rc1943403351@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941879390@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941879390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1943403351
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

> To be able to follow through on my first try, you'd need to make sure that nobody passes elaborated systems into those options

Ah, yeah. I think that's roughly what I had in mind:

1. Use option-type's `check` to reject elaborated platform definitions
2. Use option's `apply` to enforce write-only and/or return the _actual_ `pkgs.stdenv.hostPlatform`
3. Use `rawValue` and/or manual definition merging to bypass the `apply` internally
