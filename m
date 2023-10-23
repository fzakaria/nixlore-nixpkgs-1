From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use `--pipe` instead of `--pty`
Date: Mon, 23 Oct 2023 17:22:37 +0000
Message-ID: <262985.rc1369013825@nixpkgs.nixlore.dev>
In-Reply-To: <262985.rc1369008570@nixpkgs.nixlore.dev>
References: <262985@nixpkgs.nixlore.dev> <262985.rc1369008570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262985#discussion_r1369013825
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

A breaking fix? `stdout` isn't for messages - that's be quite non-standard.
