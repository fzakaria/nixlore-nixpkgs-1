From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Sat, 07 Dec 2024 22:06:04 +0000
Message-ID: <360215.rc1874571209@nixpkgs.nixlore.dev>
In-Reply-To: <360215.rc1874569990@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev> <360215.rc1874569990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#discussion_r1874571209
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -1,42 +1,168 @@
> [...]
> +    build_flags: dict[str, Args] | None = None,
> +    instantiate_flags: dict[str, Args] | None = None,
> +    copy_flags: dict[str, Args] | None = None,
> +) -> Path:
> +    r = run_wrapper(
> +        [
> +            "nix-instantiate",
> +            "--raw",

Almost sure that this was a brain fart, sorry. I think `--raw` is only for the new CLI.

I will take a look once I get home and should push a fix in #361750.
