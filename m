From: "ajamtli" <ajamtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Fri, 16 Feb 2024 20:12:25 +0000
Message-ID: <287821.rc1492944156@nixpkgs.nixlore.dev>
In-Reply-To: <287821.rc1489050343@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev> <287821.rc1489050343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#discussion_r1492944156
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -474,6 +474,11 @@ in
>                type = types.path;
>                description = lib.mdDoc "The mount point of the directory inside the virtual machine";
>              };
> +            options.securityModel = mkOption {
> +              type = types.enum [ "passthrough" "mapped" "mapped-xattr" "mapped-file" "none" ];
> +              default = "none";

I agree that it would be sensible to use the recommended model as default. However with the proposed change it will change the security model for the nix-store as well. I'll look into it! 
Thanks!
