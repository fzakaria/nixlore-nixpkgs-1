From: "ChristianBingman" <ChristianBingman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] usbipd: add usbipd service with autobind
Date: Sun, 29 Dec 2024 21:06:45 +0000
Message-ID: <348301.rc1899193185@nixpkgs.nixlore.dev>
In-Reply-To: <348301.rc1899183931@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev> <348301.rc1899183931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301#discussion_r1899193185
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
> @@ -0,0 +1,99 @@
> [...]
> +          };
> +        }) cfg.devices
> +      ))
> +      // {
> +        usbipd = {
> +          wantedBy = [ "multi-user.target" ];
> +          script = ''
> +            ${lib.getExe' pkgs.kmod "modprobe"} usbip-host usbip-core

If I could get confirmation, I am happy to remove it. Though when I initially tested this case the module was not loaded until after reboot, so that is why I added it.
