From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-image: expose diskSize as a configurable option
Date: Thu, 20 Jun 2024 15:06:38 +0000
Message-ID: <321232.rc1647738512@nixpkgs.nixlore.dev>
In-Reply-To: <321232.patch.80712f254c21@nixpkgs.nixlore.dev>
References: <321232@nixpkgs.nixlore.dev> <321232.patch.80712f254c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321232#discussion_r1647738512
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-options.nix b/nixos/modules/virtualisation/oci-options.nix
> @@ -9,6 +9,12 @@
>            Whether the OCI instance is using EFI.
>          '';
>        };
> +      diskSize = lib.mkOption {
> +        type = lib.types.int;
> +        default = 8192;
> +        description = "Size of the disk image created in MB.";
> +        example = "diskSize = 12288; # 12GiB";

```suggestion
        example = "diskSize = 12 * 1024; # 12GiB";
```
Easier on humans. They're bad at division. Humans can patch though.
