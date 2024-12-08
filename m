From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Sun, 08 Dec 2024 11:56:53 +0000
Message-ID: <360215.rc1874773515@nixpkgs.nixlore.dev>
In-Reply-To: <360215.rc1874569990@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev> <360215.rc1874569990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#discussion_r1874773515
X-GitHub-Login: jlamur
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

I continued the discussion on the other PR. Thank you! :-)
