From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Mon, 27 Oct 2025 10:25:07 +0000
Message-ID: <341129.rc2465140927@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2465140927
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,63 @@
> [...]
> -  services.timesyncd.enable = false;
> +    boot = {
> +      kernelParams = [ "console=hvc0" ];
> +      kernelModules = [
> +        "9pnet_xen"
> +        "xen_wdt"
> +        "drm_xen_front"
> +        "snd_xen_front"

These four are added by us, but why? I know `xen_wdt` should be in `boot.kernelModules`, or otherwise `/dev/watchdog*` won't exist if we later need to arm the watchdog and ping it. How about `9pnet_xen`, `drm_xen_front` and `snd_xen_front`?
