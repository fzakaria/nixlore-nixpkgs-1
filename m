From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Thu, 05 Dec 2024 21:05:38 +0000
Message-ID: <361573.rc1872109202@nixpkgs.nixlore.dev>
In-Reply-To: <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1872109202
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -50,9 +51,33 @@ let
> [...]
> +    EOL (and will therefore be removed from Nixpkgs) before an OpenZFS release
> +    is available that supports the (at that time) latest non-LTS kernel.
> +
> +    When that happens, you will *no longer be able to update* and NixOS/Nixpkgs
> +    maintainers will not be able to help you.
> +
> +    Please use an LTS kernel (e.g. `pkgs.linuxPackages`) instead if you wish to
> +    continue to use ZFS in the future in a way that NixOS/Nixpkgs can support.

```suggestion
    When that happens, you will *no longer be able to update* and NixOS/Nixpkgs maintainers will
    not be able to help you,  unless you downgrade to an LTS kernel (e.g. `pkgs.linuxPackages`).
    
    To avoid this situation it is recommended that you only use ZFS with an LTS kernel.
```
