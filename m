From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Wed, 30 Jul 2025 18:24:11 +0000
Message-ID: <421549.rc2243545887@nixpkgs.nixlore.dev>
In-Reply-To: <421549.rc2243473863@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.rc2243473863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2243545887
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -469,20 +460,12 @@ in
> [...]
> -          ''
> -        )}
> +        # Symlink to OVMF firmware code and variable template images distributed with QEMU
> +        cp -sfv $(
> +          ${pkgs.jq}/bin/jq -rs \
> +            '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' \
> +          ${cfg.qemu.package}/share/qemu/firmware/* \
> +        ) /run/${dirName}/nix-ovmf

The decision to retain QEMU's file naming scheme was intentional. It reflects the intent of the abstraction, makes it a tad easier to Google and find QEMU source code references to it.

[QEMU renames these files](https://gitlab.com/qemu-project/qemu/-/blob/master/roms/edk2-build.config#L79) from their _shared_ OVMF filenames to this format so they can co-exist in the same directory, for their intention: generic distribution. Similarly in our case, anyone running `ls /run/libvirt/nix-ovmf` can also get an immediate idea of what these files are for.

```
% \ls -1 /run/libvirt/nix-ovmf/
edk2-aarch64-code.fd
edk2-arm-code.fd
edk2-arm-vars.fd
edk2-i386-code.fd
edk2-i386-secure-code.fd
edk2-i386-vars.fd
edk2-loongarch64-code.fd
edk2-loongarch64-vars.fd
edk2-riscv-code.fd
edk2-riscv-vars.fd
edk2-x86_64-code.fd
edk2-x86_64-secure-code.fd
```
