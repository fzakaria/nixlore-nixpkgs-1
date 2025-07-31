From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Thu, 31 Jul 2025 04:31:45 +0000
Message-ID: <421549.rc2244323930@nixpkgs.nixlore.dev>
In-Reply-To: <421549.rc2243473863@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.rc2243473863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2244323930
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

> I would love to see an example setup which successfully uses `virtualisation.libvirtd.qemu.ovmf` submodule, somehow without fixing the firmware descriptor files that hardcode the nix store paths. In my experience and research prior to submitting this PR (previously I tried to salvage the submodule to decrease diff size), it simply wasn't possible to have a setup that wouldn't break if QEMU store path changed. So I'd like to push back on the statement of this PR breaking a working setup.

At the risk of repeating myself and sounding similarly combative, the issue this tries to fix was only (inadvertedly) introduced by https://github.com/NixOS/nixpkgs/pull/365435 and it was possible to create perfectly working UEFI VMs before, *just not with GNOME Boxes*. For example with virt-manager you could select UEFI firmware in the UI when creating a VM and it would get `/run/libvirt/nix-ovmf/OVMF_CODE.fd` as firmware path.

This is not about the introduction of the breaking changes itself (or the provenance regression), even though the existence of https://github.com/NixOS/nixpkgs/pull/387785 shows that it would have been possible to fix the issue in a less breaking way. The problem here is that the breaking changes are *aggressively denied* (despite being brought up by multiple people) instead of *acknowledged* and *documented*. To be more clear this should:

* Mention in the commit message that it fixes https://github.com/NixOS/nixpkgs/issues/378894 and https://github.com/NixOS/nixpkgs/pull/365435 .
* Create release notes for the breaking changes (removal of the module options, and change of the firmware paths even for VMs created before December 2024).
* Be posted in the "Breaking changes announcement for unstable" Discourse thread once merged.
