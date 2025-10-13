From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Mon, 13 Oct 2025 09:32:14 +0000
Message-ID: <341129.rc2425707469@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc2423851880@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc2423851880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2425707469
X-GitHub-Login: SigmaSquadron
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

Yeah I'm just removing all of the kernel/initrd stuff. It's clearly deprecated.
