From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Wed, 18 Jun 2025 12:08:26 +0000
Message-ID: <417191.rc2154434129@nixpkgs.nixlore.dev>
In-Reply-To: <417191.patch.616d7ff6b5bd@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev> <417191.patch.616d7ff6b5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191#discussion_r2154434129
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -114,53 +89,41 @@ def __str__(self) -> str:
> [...]
>  
>      @classmethod
> -    def parse(
> -        cls,
> -        flake_str: str,
> -        hostname_fn: Callable[[], str | None] = lambda: None,
> -    ) -> Self:
> +    def parse(cls, flake_str: str, target_host: Remote | None = None) -> Self:

For reviewers: sorry for adding a refactor for a supposedly revertion PR only but this code was really bothering me.

I understand why I wrote it that way (I wanted to make hostname computation to be lazy since it can be somewhat expensive, especially in the `--target-host` case), but I ended up creating a code that can only be summed up as "it was probably wrote by a drunk person", and I don't even drink alcohol.

If reviewing the changes is difficult, please review by commit, it should be easier to understand what is going on.
