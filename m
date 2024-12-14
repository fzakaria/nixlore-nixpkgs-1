From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: change copy closure logic when copying from_host -> to_host
Date: Sat, 14 Dec 2024 16:16:13 +0000
Message-ID: <364698.rc1885110337@nixpkgs.nixlore.dev>
In-Reply-To: <364698.rc1885103539@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev> <364698.rc1885103539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698#discussion_r1885110337
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -281,6 +276,9 @@ def reexec(
>  def execute(argv: list[str]) -> None:
>      args, args_groups = parse_args(argv)
> 
> +    if not WITH_NIX_2_18:
> +        logger.warning("you're using Nix <2.18, some features will not work correctly")

`--flake` is an example that obviously will not work if using Nix 2.3. I could have a more granular version check but I think it is too much. There are probably more cases since the code is only tested in Nix 2.24 that is the current default.
