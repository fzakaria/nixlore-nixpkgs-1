From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Wed, 27 Nov 2024 11:21:57 +0000
Message-ID: <359097.rc1860486138@nixpkgs.nixlore.dev>
In-Reply-To: <359097.rc1860468195@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev> <359097.rc1860468195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097#discussion_r1860486138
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

No, SSH's TTY (the `-t` flag) is never used anymore, this is why we have `--ask-sudo-password` (that asks the password using Python's `getpass` instead and pass the password via stdin using `--stdin` flag in `sudo`).

The reason for it is because SSH's TTY mess up with lots of the expectations you have with SSH, e.g.: it combines stdout and stderr in one stream (stdout), so if you expect a command to print something to stderr for example it will be wrong.

Of course this can be workaround, but it is better to simple not do it. The bonus is that using something like `--ask-sudo-password` means we avoid the previous issue where the `sudo` password were asked twice because each SSH connection created a new TTY and by default the SSH cache is associated to each TTY (it can be changed, but it is rarely done so). Also this is the way other tools do it, for example Ansible has a `--ask-become-pass` that is similar behavior of `--ask-sudo-password`.
