From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 10:32:23 +0000
Message-ID: <334340.rc1715065017@nixpkgs.nixlore.dev>
In-Reply-To: <334340.rc1715050894@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev> <334340.rc1715050894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#discussion_r1715065017
X-GitHub-Login: eljamm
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

@SomeoneSerge Do you think this is better?

```nix
kernelModules =
  lib.optionals config.services.xserver.enable [
    "nvidia"
    "nvidia_modeset"
    "nvidia_drm"
  ]
  # With the open driver, nvidia-uvm does not automatically load as
  # a softdep of the nvidia module, so we need to explicitly load it for now.
  # See https://github.com/NixOS/nixpkgs/issues/334180
  ++ lib.optionals (config.services.xserver.enable && cfg.open) [ "nvidia_uvm" ];
```
