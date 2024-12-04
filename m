From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 04:35:55 +0000
Message-ID: <361573.rc1868706731@nixpkgs.nixlore.dev>
In-Reply-To: <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1868706731
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -50,9 +51,37 @@ let
> [...]
> +    Please use the latest LTS kernel (`pkgs.linuxPackages`) instead if you wish
> +    to continue to use ZFS in the future in a way that NixOS/Nixpkgs supports.
> +
> +    The ZFS package can be overridden with `allowNonLTS = true` to hide this
> +    warning if you are willing to risk running into the described issue. The
> +    NixOS option `boot.zfs.allowNonLTS` also exists for convenience. **Do not
> +    create issues regarding to ZFS kernel support if you enable this flag; it is
> +    not supported and will not be supported.

```suggestion
    You have enabled the ZFS kernel module in combination with a non-LTS kernel, 
    which could prevent you from upgrading for days or weeks due to misalignment
    in upstream release cycles. This configuration may received limited support
    accordingly.

    Please use the latest LTS kernel (`pkgs.linuxPackages`), remove zfs, set the 
    NixOS option `boot.zfs.allowNonLTS`, or see more options at
    https://wiki.nixos.org/wiki/ZFS
```

Here's a shorter version that I think is still much too long. Let's keep it short and to the point if we're going to warn users.

I'm still not convinced about this constant warning, and may prefer users opt in explicitly.
