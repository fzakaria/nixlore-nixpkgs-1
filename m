From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Wed, 16 Jul 2025 16:29:35 +0000
Message-ID: <421088.rc2210917647@nixpkgs.nixlore.dev>
In-Reply-To: <421088.patch.117bbae49ce0@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev> <421088.patch.117bbae49ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#discussion_r2210917647
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -129,137 +128,191 @@
> [...]
> +    (lib.mkIf config.hardware.nvidia-container-toolkit.enable {
> +      assertions = [
> +        {
> +          assertion =
> +            config.hardware.nvidia.datacenter.enable
> +            || lib.elem "nvidia" config.services.xserver.videoDrivers
> +            || config.hardware.nvidia-container-toolkit.suppressNvidiaDriverAssertion;
> +          message = ''`nvidia-container-toolkit` requires nvidia drivers: set `hardware.nvidia.datacenter.enable`, add "nvidia" to `services.xserver.videoDrivers`, or set `hardware.nvidia-container-toolkit.suppressNvidiaDriverAssertion` if the driver is provided by another NixOS module (e.g. from NixOS-WSL)'';

I would prefer that these are separate assertions (since they're OR'ed together) to disambiguate failures.
