From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use `--pipe` instead of `--pty`
Date: Mon, 23 Oct 2023 20:28:03 +0000
Message-ID: <262985.rc1369231897@nixpkgs.nixlore.dev>
In-Reply-To: <262985.rc1369008570@nixpkgs.nixlore.dev>
References: <262985@nixpkgs.nixlore.dev> <262985.rc1369008570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262985#discussion_r1369231897
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
> @@ -60,7 +60,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>        # Need to run `nixos-rebuild` twice because the first run will install
>        # GRUB anyway
>        with subtest("Switch system again and install bootloader"):
> -          result = machine.succeed("nixos-rebuild switch --install-bootloader")
> +          result = machine.succeed("nixos-rebuild switch --install-bootloader 2>&1")

> why it was working before

A pty is a single file descriptor iirc, so the information of which std stream was used was lost, with systemd-run deciding to send it to `stdout` apparently?

This make `--pipe` seem like a _fix_ more than anything.

Slightly unfortunate that we don't have a pty anymore, because we do have one in the Nix sandbox for instance (but with stdin from `/dev/null`). Not a big deal; it least it will consistently not have one from now on.
