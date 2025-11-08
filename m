From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sat, 08 Nov 2025 22:19:05 +0000
Message-ID: <341129.rc2507301216@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc2465124424@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc2465124424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2507301216
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,63 @@
> [...]
> +      kernelParams = [ "console=hvc0" ];
> +      kernelModules = [
> +        "9pnet_xen"
> +        "xen_wdt"
> +        "drm_xen_front"
> +        "snd_xen_front"
> +      ];
> +      initrd.kernelModules = [

@hehongbo - As you have mentioned, `xen_hcd` and `xen_pcifront` would be used in server workloads for passing through USB and PCI devices, but that's not typical for a Xen DomU. The modules being available is helpful but loading them by default is not required I would say. `xen_blkfront` should be loaded by default given it's going to also be providing the boot/root volume in some cases, my understanding is that the SCSI driver is not always used for this. `xen_tpmfront` I think is similar to `xen_hcd` and `xen_pcifront` - having it available is good for TPM-based unlock if that's something that someone wants to experiement with or configure, but we don't need to load it by default. In my view, we should likely remove them from `kernelModules` and add them to `availableKernelModules` as you suggested.
