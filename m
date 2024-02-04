From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sun, 04 Feb 2024 20:48:48 +0000
Message-ID: <284507.rc1477436036@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1477056703@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1477056703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477436036
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix
> @@ -0,0 +1,84 @@
> [...]
> +    # those at `/etc/cdi` (static dir). The latter ones are configured through `virtualisation.containers.cdi`.
> +    # If the user is changing one and another back and forth trying the best setup for them, and we don't
> +    # clean up the generated files, they might not see their changes applied to `/etc/cdi` due to our lack
> +    # of cleanup at `/var/run/cdi`. If nvidia-container-toolkit is not enabled, and the generated file exists,
> +    # clean it up.
> +    #
> +    # [1] https://github.com/cncf-tags/container-device-interface/blob/7b540ad63013eafbb6779fd06e3235653528d4ae/pkg/cdi/spec-dirs.go#L26-L31
> +    systemd.services.nvidia-container-toolkit-cleanup = lib.mkIf (!config.hardware.nvidia-container-toolkit.enable) {

> Is there a chance we could everything to systemd.exec's RuntimeDirecty and not implement the cleanup?

I have updated the PR to use RuntimeDirectory. However, this is tangential. The main problem is, suppose a user does the following:

1. Sets `hardware.nvidia-container-toolkit.enable = true`. Switches to this configuration.
    1. Nix will create `/run/cdi/nvidia-container-toolkit.json`.
1. Sets `hardware.nvidia-container-toolkit.enable = false`. Switches to this configuration.
    1. We need to clean `/run/cdi/nvidia-container-toolkit.json` here.
    
If we don't clean up, there are chances that the user sets `virtualisation.containers.cdi`, but this is not honored by container runtimes because they are prioritizing the leftovers at `/run/cdi/nvidia-container-toolkit.json`.
