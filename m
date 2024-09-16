From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Mon, 16 Sep 2024 04:11:58 +0000
Message-ID: <339025.rc1760509004@nixpkgs.nixlore.dev>
In-Reply-To: <339025.rc1758956295@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev> <339025.rc1758956295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#discussion_r1760509004
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -287,6 +290,10 @@ in
>                assertion = !(nvidiaEnabled && cfg.datacenter.enable);
>                message = "You cannot configure both X11 and Data Center drivers at the same time.";
>              }
> +            {
> +              assertion = cfg.open != null;
> +              message = "`hardware.nvidia.open` must be defined when using driver versions >= 560.";
> +            }

I believe the open modules support the datacenter drivers as well, so putting this behind the `nvidiaEnabled` conditional (which only checks if `services.xserver.videoDrivers` includes `"nvidia"`) with some of the other assertions could cause this to not work in the event of only `hardware.nvidia.datacenter.enable` being set
