From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Sat, 14 Sep 2024 22:27:54 +0000
Message-ID: <339025.rc1759869930@nixpkgs.nixlore.dev>
In-Reply-To: <339025.rc1758970487@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev> <339025.rc1758970487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#discussion_r1759869930
X-GitHub-Login: SuperSandro2000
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

Let's use open source and closed source drivers to not allow any confusion here.
