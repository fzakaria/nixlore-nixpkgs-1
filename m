From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: change copy closure logic when copying from_host -> to_host
Date: Sat, 14 Dec 2024 15:50:56 +0000
Message-ID: <364698.rc1885103539@nixpkgs.nixlore.dev>
In-Reply-To: <364698.patch.38c8c39b6d32@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev> <364698.patch.38c8c39b6d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698#discussion_r1885103539
X-GitHub-Login: jlamur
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

"will" or "may"? If that's only about the nix copy needing an additional round-trip, maybe you should explain that? From what I understand, it is not that it does "not work correctly" (ie. the switch will still work as expected), it is that it is less efficient, right?
Or is it about something else?
