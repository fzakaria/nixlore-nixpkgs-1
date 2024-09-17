From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Tue, 17 Sep 2024 09:01:29 +0000
Message-ID: <341596.rc1762697224@nixpkgs.nixlore.dev>
In-Reply-To: <341596.rc1758990165@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev> <341596.rc1758990165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#discussion_r1762697224
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -206,6 +206,7 @@ let
>          (builtins.filter (kPkgs: (builtins.tryEval kPkgs).success && kPkgs ? kernel && kPkgs.kernel.pname == "linux" && kernelCompatible kPkgs.kernel))
>          (builtins.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)))
>          lib.last
> +        (lib.warn "zfs.latestCompatibleLinuxPackages is deprecated and will be removed prior to 25.05. If using the stable LTS kernel is not possible then you should explicitly pin a specific kernel release. For example, `boot.kernelPackages = pkgs.linuxPackages_6_6`.")

Nit:

```suggestion
        (lib.warn "zfs.latestCompatibleLinuxPackages is deprecated and will be removed prior to 25.05. If using the stable LTS kernel (default `linuxPackages`) is not possible then you should explicitly pin a specific kernel release. For example, `boot.kernelPackages = pkgs.linuxPackages_6_6`. Please be aware that non-LTS kernels are likely to go EOL before ZFS supports the latest supported non-LTS release.")
```
