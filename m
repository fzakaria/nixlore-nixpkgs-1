From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sun, 02 Feb 2025 10:52:21 +0000
Message-ID: <376988.rc1938461119@nixpkgs.nixlore.dev>
In-Reply-To: <376988.patch.0a1937114613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.patch.0a1937114613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1938461119
X-GitHub-Login: roberth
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

Please add this back (or something like it), so that the type of `config.nixpkgs.hostPlatform` is always a platform attrset.
