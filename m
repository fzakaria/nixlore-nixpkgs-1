From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-image: support NVMe and UEFI
Date: Sun, 05 Nov 2023 13:00:47 +0000
Message-ID: <265481.rc1382571544@nixpkgs.nixlore.dev>
In-Reply-To: <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
References: <265481@nixpkgs.nixlore.dev> <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265481#discussion_r1382571544
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -44,10 +44,30 @@ in
> [...]
> +        Whether to support NVMe devices.
> +      '';
> +    };
>    };
>  
>    #### implementation
>    config = {
> +    boot.initrd.availableKernelModules = mkIf cfg.nvme [ "nvme" ];

nvme is already included by default, see nixos/modules/system/boot/kernel.nix and https://search.nixos.org/options?channel=unstable&show=boot.initrd.includeDefaultModules&from=0&size=50&sort=relevance&type=packages&query=includeDefault

We can add it in case the user disables includeDefaultModules, but then please do that unconditionally
