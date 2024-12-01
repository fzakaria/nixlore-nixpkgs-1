From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Sun, 01 Dec 2024 20:15:58 +0000
Message-ID: <360215.rc1865002823@nixpkgs.nixlore.dev>
In-Reply-To: <360215.rc1865002051@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev> <360215.rc1865002051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#discussion_r1865002823
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -131,47 +140,82 @@ def parser_warn(msg: str) -> None:
> [...]
> +    flake_build_flags: dict[str, Args],
> +) -> None:
> +    drv = None
> +    try:
> +        # Need to set target_host=None, to avoid connecting to remote
> +        if flake := Flake.from_arg(args.flake, None):
> +            drv = nix.build_flake(
> +                "pkgs.nixos-rebuild-ng",

Yes, I will eventually introduce `config.system.build.nixos-rebuild-ng` when I change the module system to make an opt-in for `nixos-rebuild-ng`.

For now this is mostly for testing. I don't want to do any module changes in this PR since it is already big enough.
