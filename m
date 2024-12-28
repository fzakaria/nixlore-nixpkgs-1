From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 28 Dec 2024 19:29:18 +0000
Message-ID: <359365.rc1898977211@nixpkgs.nixlore.dev>
In-Reply-To: <359365.patch.b5592e116529@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.patch.b5592e116529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1898977211
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -55,31 +72,19 @@ in
> [...]
> -    '';
> +    services.udev.extraRules =
> +      with builtins;
> +      concatStringsSep "\n" (
> +        map (i: ''
> +          ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:${toString i}", ATTR{removable}=="0", SYMLINK+="disk/by-lun/${toString i}"
> +        '') (lib.range 1 15)
> +      );

```suggestion
    services.udev.extraRules = lib.concatMapStrings (i: ''
      ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:${toString i}", ATTR{removable}=="0", SYMLINK+="disk/by-lun/${toString i}"
    '') (lib.range 1 15);
```
