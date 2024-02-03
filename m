From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sat, 03 Feb 2024 22:50:33 +0000
Message-ID: <284507.rc1477136429@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1477135741@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1477135741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477136429
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix
> @@ -0,0 +1,84 @@
> [...]
> +      description = "Container Device Interface (CDI) for Nvidia generator";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "systemd-udev-settle.service" ];
> +      serviceConfig = {
> +        ExecStart = let
> +          script = pkgs.writeScriptBin "nvidia-cdi-generator" ''
> +            #! ${pkgs.runtimeShell}
> +            mkdir -p /var/run/cdi

I was thinking in using `/run`, but the spec mentions `/var/run` specifically. Although it's a symlink I'd prefer if we can be 1:1 with the spec: https://github.com/cncf-tags/container-device-interface/blob/7b540ad63013eafbb6779fd06e3235653528d4ae/pkg/cdi/spec-dirs.go#L26-L31.

It's also configurable on some runtimes (https://github.com/cncf-tags/container-device-interface/tree/7b540ad63013eafbb6779fd06e3235653528d4ae#how-to-configure-cdi), but I think it would be good to keep us as close as possible to the spec.
