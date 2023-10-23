From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Mon, 23 Oct 2023 10:40:42 +0000
Message-ID: <262724.rc1368468183@nixpkgs.nixlore.dev>
In-Reply-To: <262724.patch.ccebc899547d@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev> <262724.patch.ccebc899547d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#discussion_r1368468183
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

```suggestion
          assert "Installation finished. No error reported." in result
          
          # at this point we've tested regression #262724, but haven't tested the bootloader itself
          # TODO: figure out how to how to tell the test driver to start the bootloader instead of
          # booting into the kernel directly.
```
