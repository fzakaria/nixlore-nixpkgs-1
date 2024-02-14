From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Wed, 14 Feb 2024 07:54:15 +0000
Message-ID: <287821.rc1489049078@nixpkgs.nixlore.dev>
In-Reply-To: <287821.patch.cb46e6864bec@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev> <287821.patch.cb46e6864bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#discussion_r1489049078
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
> +              description = lib.mdDoc "The security model to use for this share";

```suggestion
              description = lib.mdDoc ''
                The security model to use for this share:

                - `passthrough`: files are stored using the same credentials as they are created on the guest (this requires QEMU to run as root)
                - `mapped-xattr`: some of the file attributes like uid, gid, mode bits and link target are stored as file attributes
                - `mapped-file`: the attributes are stored in the hidden .virtfs_metadata directory. Directories exported by this security model cannot interact with other unix tools
                - `none`: same as "passthrough" except the sever won't report failures if it fails to set file attributes like ownership
              '';
```
