From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] usbipd: add usbipd service with autobind
Date: Sun, 29 Dec 2024 19:55:31 +0000
Message-ID: <348301.rc1899185156@nixpkgs.nixlore.dev>
In-Reply-To: <348301.rc1899183931@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev> <348301.rc1899183931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301#discussion_r1899185156
X-GitHub-Login: FliegendeWurst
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

rke2 does not set boot.kernelModules. My understanding is that putting something in `boot.kernelModules` is almost equivalent to a `modprobe` call at boot time.
