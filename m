From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Wed, 16 Jul 2025 16:31:42 +0000
Message-ID: <421088.rc2210921980@nixpkgs.nixlore.dev>
In-Reply-To: <421088.patch.117bbae49ce0@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev> <421088.patch.117bbae49ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#discussion_r2210921980
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -129,137 +128,191 @@
> [...]
> -      wantedBy = [ "multi-user.target" ];
> -      after = [ "systemd-udev-settle.service" ];
> -      serviceConfig = {
> -        RuntimeDirectory = "cdi";
> -        RemainAfterExit = true;
> -        ExecStart =
> +      hardware = {
> +        graphics.enable = lib.mkIf (!config.hardware.nvidia.datacenter.enable) true;

Could this be simplified to just `!config.hardware.nvidia.datacenter.enable`, or should it really be unset (instead of `false`) when `config.hardware.nvidia.datacenter.enable` is `true`?
