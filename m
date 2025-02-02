From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sun, 02 Feb 2025 11:58:11 +0000
Message-ID: <376988.rc1938474135@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1938461119@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1938461119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1938474135
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -195,13 +198,10 @@ in
> [...]
> -      type = lib.types.either lib.types.str lib.types.attrs; # TODO utilize lib.systems.parsedPlatform
> +      type = lib.types.either lib.types.str lib.types.attrs;
>        example = {
>          system = "aarch64-linux";
>        };
> -      # Make sure that the final value has all fields for sake of other modules
> -      # referring to this. TODO make `lib.systems` itself use the module system.
> -      apply = lib.systems.elaborate;

So, if we do that, then we can't do any of this PR, essentially.

Citing from the commit message:

> The description for options.nixpkgs.system already hints at this:
>
>  Neither ${opt.system} nor any other option in nixpkgs.* is meant
>  to be read by modules and configurations.
>  Use pkgs.stdenv.hostPlatform instead.
>
> We can support this goal by not elaborating the systems anymore, forcing
> users to go via pkgs.stdenv.

It seems the intent of the `apply = elaborate` was, that consumers could look at `config.nixpkgs.hostPlatform` and use it for downstream logic... but the comment cited above already says otherwise.

Also, almost every consumer already depended on `stdenv.hostPlatform` instead - except for two tests. I think this makes more sense.

What's your reasoning to not do it like this / what am I missing?
