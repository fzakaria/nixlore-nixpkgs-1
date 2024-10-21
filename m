From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: nvidia driver: don't enable, assert enabled
Date: Mon, 21 Oct 2024 21:05:32 +0000
Message-ID: <350339.rc1809535208@nixpkgs.nixlore.dev>
In-Reply-To: <350339.rc1809525669@nixpkgs.nixlore.dev>
References: <350339@nixpkgs.nixlore.dev> <350339.rc1809525669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350339#discussion_r1809535208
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
> +      { assertion = !config.hardware.nvidia.open;
> +        message = "nvidia-container-toolkit requires the unfree Nvidia driver (set hardware.nvidia.open = false)";

My reading of nixos/modules/hardware/video/nvidia.nix is that currently the upstream open-source driver is enabled by

```
{
  ...videoDrivers = [ "nvidia" ];
  ...nvidia.open = true;
}
```

Which, btw, is implement in a truly horrific way (`if open then package.open else package.bin`, even though `package.open` and `package` are entirely different derivations and only one of them is source-built... boi does this need a refactoring
