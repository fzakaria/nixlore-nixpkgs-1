From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 05:32:11 +0000
Message-ID: <330917.rc1696332040@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1696086448@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1696086448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1696332040
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,222 @@
> [...]
> +      TRANSPARENT_HUGEPAGE_ALWAYS = lib.mkOverride 60 yes;
> +
> +      USER_NS = yes;
> +
> +      # Modules
> +      I2C_NCT6775 = module;
> +      NTSYNC = module;
> +      V4L2_LOOPBACK = module;

Nixpkgs has a out-of-tree version of v4l2loopback that can be built and installed for the current kernel version by adding it to `boot.extraModulePackages`. That would be roughly equivalent to v4l2loopback-dkms packages on distros like Arch. 

In general, it's better to use in-tree versions of modules whenever they're available and up to date. The CachyOS in-tree version might have some changes that fix build errors or bugs specific to the patched kernel. 

Simply having v4l2loopback in linuxPackages will do no harm, but users of linux-cachyos shouldn't install it. If it builds, it will likely override the module version that comes with the kernel and it might either work worse or the same.

If there is a way to blacklist the extra v4l2loopback package for linux-cachyos or replace it with an empty package, it would probably be the way to go. We'd avoid potential bug reports from users who used the extra module on another kernel and forgot to remove it when switching to linux-cachyos.
