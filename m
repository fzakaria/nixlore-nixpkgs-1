From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sun, 12 Oct 2025 12:33:02 +0000
Message-ID: <341129.rc2423851880@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2423851880
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,107 @@
> [...]
> +      };
> +    }
> +    (mkIf (!agentOnly) {
> +      boot = {
> +        # PV/PVH guests are booted by the hypervisor, so we don't need a bootloader.
> +        loader.grub.device = optionalString isPV "nodev";
> +        # PV/PVH guests don't need a kernel or initrd, as they're provided by Xen.
> +        kernel.enable = isHVM;

Not the case when PvGrub/PvhGrub is used.

If PvGrub/PvhGrub is used, Xen only provides the Grub bin as a "kernel" and then Grub will search for the existence of `grub.cfg` and load the kernel accordingly.

Also, we might have a similar situation for OVMF in the near future—I believe Vates is working on the PVH-kernel variant of OVMF (as mentioned [here](https://xcp-ng.org/forum/topic/10862/early-testable-pvh-support)).
