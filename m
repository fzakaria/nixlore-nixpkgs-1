From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Mon, 23 Oct 2023 10:41:29 +0000
Message-ID: <262724.rc1368468945@nixpkgs.nixlore.dev>
In-Reply-To: <262724.rc1368468183@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev> <262724.rc1368468183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#discussion_r1368468945
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
> @@ -0,0 +1,73 @@
> [...]
> +      # GRUB anyway
> +      with subtest("Switch system again and install bootloader"):
> +          result = machine.succeed("nixos-rebuild switch --install-bootloader")
> +          # install-grub2.pl messages
> +          assert "updating GRUB 2 menu..." in result
> +          assert "installing the GRUB 2 boot loader on /dev/vda..." in result
> +          # GRUB message
> +          assert "Installation finished. No error reported." in result

Alternatively, enable `virtualisation.useBootLoader`?
Maybe break it intentionally before installing it.
