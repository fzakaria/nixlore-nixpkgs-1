From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Wed, 14 Feb 2024 07:55:26 +0000
Message-ID: <287821.rc1489050343@nixpkgs.nixlore.dev>
In-Reply-To: <287821.patch.cb46e6864bec@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev> <287821.patch.cb46e6864bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#discussion_r1489050343
X-GitHub-Login: rnhmjoj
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

It would be a good idea to change this to `mapped-xattr`. This is what qemu recommends and shouldn't cause issues, though it would require some testing.
