From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sat, 08 Nov 2025 22:22:29 +0000
Message-ID: <341129.rc2507307338@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc2465124424@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc2465124424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2507307338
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

@hehongbo - also, on `xenfs` is able to be used by guests for sharing information, but is not used by `xenstored` which uses `xenbus`. So I think `xenfs` should not need to be loaded by default. We can always remove it, and if a use case is presented for it, we can easily re-add it to `availableKernelModules`. I doesn't need to be loaded by default or in the initramfs as far as I am aware though.
