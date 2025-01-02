From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Thu, 02 Jan 2025 12:14:30 +0000
Message-ID: <362197.rc1900820804@nixpkgs.nixlore.dev>
In-Reply-To: <362197.patch.6f481dc218ff@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev> <362197.patch.6f481dc218ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197#discussion_r1900820804
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -79,7 +88,7 @@
>  
>    config = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
>      assertions = [
> -      { assertion = config.hardware.nvidia.datacenter.enable || lib.elem "nvidia" config.services.xserver.videoDrivers;
> +      { assertion = config.hardware.nvidia.datacenter.enable || lib.elem "nvidia" config.services.xserver.videoDrivers || config.hardware.nvidia-container-toolkit.noNvidiaDriverAssertion;
>          message = ''`nvidia-container-toolkit` requires nvidia datacenter or desktop drivers: set `hardware.nvidia.datacenter.enable` or add "nvidia" to `services.xserver.videoDrivers`'';

The message should reference the new option
