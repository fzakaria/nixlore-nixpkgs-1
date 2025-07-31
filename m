From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Thu, 31 Jul 2025 05:06:02 +0000
Message-ID: <421549.rc2244360200@nixpkgs.nixlore.dev>
In-Reply-To: <421549.rc2243473863@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.rc2243473863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2244360200
X-GitHub-Login: kevinmehall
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

Are you saying you have a VM on current NixOS that is configured with `<loader readonly="yes" secure="yes" type="pflash" format="raw">/run/libvirt/nix-ovmf/OVMF_CODE.fd</loader>` and `<nvram template="/run/libvirt/nix-ovmf/OVMF_VARS.fd" templateFormat="raw" format="raw">` and boots successfully? Because while those paths exist on my system, when I attempt to put them in the configuration in virt-manager as a workaround for the issue, it fails to save with `Unable to find 'efi' firmware that is compatible with the current configuration`, the same error as when attempting to boot the VM after the store paths change. It seems that it won't accept any paths other than the ones in the JSON file. As far as I can tell, the only configuration that works is the one with the full store path, currently `/nix/store/k8yrh30af29i0zxh4snkpyw94r2psvx2-qemu-10.0.2/share/qemu/edk2-x86_64-secure-code.fd`, which changes and breaks any time qemu is rebuilt and the store paths in its JSON file change.

If there is a way to get it to accept a stable path currently I'd love to know as a workaround in the mean time.
