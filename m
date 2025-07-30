From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Wed, 30 Jul 2025 17:56:37 +0000
Message-ID: <421549.rc2243473863@nixpkgs.nixlore.dev>
In-Reply-To: <421549.patch.e744158bf0d6@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.patch.e744158bf0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2243473863
X-GitHub-Login: alois31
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

Previously the firmware had a path like (examples are x86_64) `/run/libvirt/nix-ovmf/OVMF_CODE.fd`, now it is `/run/libvirt/nix-ovmf/edk2-x86_64-code.fd`. This breaks pre-existing old virtual machines, although only once, so maybe it's still less bad than doing nothing?
