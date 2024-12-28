From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 28 Dec 2024 19:35:12 +0000
Message-ID: <359365.rc1898977950@nixpkgs.nixlore.dev>
In-Reply-To: <359365.patch.6c443658e6ed@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.patch.6c443658e6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1898977950
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-config-user.nix b/nixos/modules/virtualisation/azure-config-user.nix
> @@ -8,5 +8,11 @@
> [...]
> -  imports = [ "${modulesPath}/virtualisation/azure-common.nix" ];
> +  imports = [
> +    "${modulesPath}/virtualisation/azure-common.nix"
> +    "${modulesPath}/virtualisation/azure-image.nix"
> +  ];
> +
> +  # Please update the VM Generation to the actual value
> +  virtualisation.azureImage.vmGeneration = "v1";

```suggestion
```
Overwriting an option with its default value seems redundant. Maybe put this to the comment above?
