From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-image: support NVMe and UEFI
Date: Tue, 07 Nov 2023 18:58:14 +0000
Message-ID: <265481.rc1385414798@nixpkgs.nixlore.dev>
In-Reply-To: <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
References: <265481@nixpkgs.nixlore.dev> <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265481#discussion_r1385414798
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -44,10 +44,22 @@ in
> [...]
>    };
>  
>    #### implementation
>    config = {
> +    boot.initrd.availableKernelModules = [ "nvme" ];
> +    boot.loader.grub.device = mkIf cfg.efi (mkForce "nodev") ;
> +    boot.loader.grub.efiSupport = mkIf cfg.efi true;
> +    boot.loader.grub.efiInstallAsRemovable = mkIf cfg.efi true;

Maybe:

```suggestion
    boot.loader.grub = mkIf cfg.efi {
      device = (mkForce "nodev") ;
      efiSupport = true;
      efiInstallAsRemovable = true;
    };
```
