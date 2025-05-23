From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.limine.bios: init
Date: Fri, 23 May 2025 09:06:07 +0000
Message-ID: <391368.rc2104163983@nixpkgs.nixlore.dev>
In-Reply-To: <391368.patch.cda517e58881@nixpkgs.nixlore.dev>
References: <391368@nixpkgs.nixlore.dev> <391368.patch.cda517e58881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391368#discussion_r2104163983
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -929,6 +952,16 @@ in
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        If enabled for legacy MBR VMs, the VM image will have a separate boot
> +        partition mounted at /boot.
> +        useBootPartition is ignored if useEFIBoot == true.
> +      '';
> +    };

```suggestion
    virtualisation.useBootPartition = mkEnableOption null // {
      description = ''
        If enabled for legacy MBR VMs, the VM image will have a separate boot
        partition mounted at /boot.
        useBootPartition is ignored if useEFIBoot == true.
      '';
    };
```
