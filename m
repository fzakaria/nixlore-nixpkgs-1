From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 10:21:06 +0000
Message-ID: <334340.rc1715050894@nixpkgs.nixlore.dev>
In-Reply-To: <334340.patch.4548c3928621@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev> <334340.patch.4548c3928621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#discussion_r1715050894
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -572,11 +572,15 @@ in
> [...]
> +            kernelModules = lib.optionals config.services.xserver.enable (
> +              [
> +                "nvidia"
> +                "nvidia_modeset"
> +                "nvidia_drm"
> +              ]
> +              # See https://github.com/NixOS/nixpkgs/issues/334180
> +              ++ lib.optionals cfg.open [ "nvidia_uvm" ]

`cfg.open && config.services.xserver.enable` then, I suppose; a short tldr for the url would be nice, like "softdep observed not to work reliably with the open driver"
