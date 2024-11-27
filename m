From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Wed, 27 Nov 2024 11:27:01 +0000
Message-ID: <359097.rc1860493082@nixpkgs.nixlore.dev>
In-Reply-To: <359097.rc1860468195@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev> <359097.rc1860468195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097#discussion_r1860493082
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -112,7 +112,7 @@ def parser_warn(msg):
>  
>      # TODO: use deprecated=True in Python >=3.13
>      if args.no_ssh_tty:
> -        parser_warn("--no-ssh-tty deprecated, SSH's pseudo-TTY is never used anymore")
> +        parser_warn("--no-ssh-tty deprecated, SSH's TTY is never used anymore")

This is the same reason why I decided to alert the user if they set `-t`, `-tt`, `RequestTTY=yes` and `RequestTTY=force` in `NIX_SSHOPTS`. We will respect that for now and I don't think it is causing issues (heck, I had `RequestTTY=force` set in my `NIX_SSHOPTS` because I wanted to get prompt for sudo password in an older version of `nixos-rebuild` that didn't pass the `-t` flag, and it didn't cause any issues in `nixos-rebuild-ng`). But I think it is better to make it clear to the user that it may cause issues in future.
