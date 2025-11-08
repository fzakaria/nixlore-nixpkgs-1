From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sat, 08 Nov 2025 22:11:34 +0000
Message-ID: <341129.rc2507285227@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc2465140927@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc2465140927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2507285227
X-GitHub-Login: digitalrane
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

@hehongbo - My understanding is these are only used for graphical domains (say, in a Qubes setting) to enable passthrough of paravirtualized sound and graphics. `9pnet_xen` is used for sharing folders, also used commonly in Qubes/workstation settings. I don't think they need to be enabled by default, but it also shouldn't hurt anything to load them by default, as they are just the front driver, they don't enable anything by default. Potentially this is an increase in attack surface for the domain, so we could also avoid loading them by default and add a configuration option for "enableDesktopModules" or some similar option. What do you think?
