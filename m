From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Mon, 27 Oct 2025 10:19:13 +0000
Message-ID: <341129.rc2465124424@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2465124424
X-GitHub-Login: hehongbo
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

```suggestion
      initrd.availableKernelModules = [
```

I'm not 100% sure, but I don't feel good on server VMs being given `xen_hcd`, `xen_pcifront`, `xen_tpmfront`, and also `drm_xen_front`, `snd_xen_front`, even if I don't need paravirtualized USB / PCI Passthru / vTPM / display and sound. 

- At least I know `xen_blkfront` is safe to stay `availableKernelModules`, that's also how `nixos-generate-config` generates the `hardware-configuration.nix` on a DomU guest.
- Similarly, I assume that stage-1 can autoload paravirtualize SCSI (`xen_scsifront`) if the root volume is provided by that.
- `xen_netfront` will be autoloaded via udev on stage-2, but in case someone wants network-based volume unlock, we can also provide that as `available`. The [module profile](https://github.com/NixOS/nixpkgs/blob/914987bacba41efc8db276832a1f294a935b38d7/nixos/modules/profiles/qemu-guest.nix#L8) for the KVM+QEMU+VirtIO combination also does this. Similar for TPM, maybe we can chuck that into `available` so it can be autoloaded if someone wants to use it for volume unlock.
- `xenfs`: Wait, isn't this only needed on Dom0? I thought XenBus is the actual interface that the guest agent communicates with the store on Dom0, I can also confirm that I can get DomU information with `xenstore-ls` on Dom0, with or without `xenfs` loaded on DomU.

Also, the old `xen-domU.nix` placed these in `boot.initrd.kernelModules` and the history of it can track to the early days of NixOS, so I assume some of them are not necessarily correct, but I'm not sure if all of them can be autoloaded.
