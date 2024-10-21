From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: nvidia driver: don't enable, assert enabled
Date: Mon, 21 Oct 2024 21:39:33 +0000
Message-ID: <350339.rc1809572883@nixpkgs.nixlore.dev>
In-Reply-To: <350339.patch.3f119f80a5e8@nixpkgs.nixlore.dev>
References: <350339@nixpkgs.nixlore.dev> <350339.patch.3f119f80a5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350339#discussion_r1809572883
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -78,6 +78,11 @@
>    };
>  
>    config = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
> +    assertions = [
> +      { assertion = config.hardware.nvidia.datacenter.enable || lib.elem "nvidia" config.services.xserver.videoDrivers;
> +        message = "nvidia-container-toolkit requires either the datacenter driver (hardware.nvidia.datacenter.enable) or the nvidia driver present in services.xserver.videoDrivers";

```suggestion
        message = ''`nvidia-container-toolkit` requires nvidia datacenter or desktop drivers: set `hardware.nvidia.datacenter.enable` or add "nvidia" to `services.xserver.videoDrivers`'';
```
