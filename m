From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Thu, 31 Jul 2025 05:55:51 +0000
Message-ID: <421549.rc2244418888@nixpkgs.nixlore.dev>
In-Reply-To: <421549.rc2243473863@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.rc2243473863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2244418888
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

I have `<loader readonly="yes" type="pflash" format="raw">/run/libvirt/nix-ovmf/OVMF_CODE.fd</loader>` and `<nvram template="/run/libvirt/nix-ovmf/OVMF_VARS.fd" format="raw">` in my old VMs as well. I think removing `firmware=efi` attribute from the `<os>` element fixes this error.
