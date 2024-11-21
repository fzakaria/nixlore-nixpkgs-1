From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Thu, 21 Nov 2024 21:09:32 +0000
Message-ID: <357717.rc1852910503@nixpkgs.nixlore.dev>
In-Reply-To: <357717.patch.2b2a669741df@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.patch.2b2a669741df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1852910503
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/coral.nix b/nixos/modules/hardware/coral.nix
> @@ -0,0 +1,44 @@
> [...]
> +    })
> +    (mkIf cfg.usb.enable {
> +      services.udev.packages = with pkgs; [ libedgeptu ];
> +    })
> +    (mkIf cfg.pcie.enable {
> +      boot = {
> +        kernelPackages = with config.boot.kernelPackages; [ gasket ];
> +        kernelModules = [

I think preloading the kernel modules isn't necessary.  Or at least I don't need it for my coral pcie tpu.
