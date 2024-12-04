From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 22:03:36 +0000
Message-ID: <361573.rc1870341277@nixpkgs.nixlore.dev>
In-Reply-To: <361573.rc1868706731@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.rc1868706731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1870341277
X-GitHub-Login: amarshall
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

Making the warning opt-in mostly defeats the purpose though, no? Since the main target (IMO) is folks who don’t know about the problem, not folks who do but have accidentally ended up with an unexpected Kernel version.

I would say “Please use the latest LTS kernel” → “Please either use an LTS kernel (e.g. `pkgs.linuxPackages`),”. Leading either disam

I would adjust last paragraph to perhaps:

> Please use either the latest LTS kernel (e.g. `pkgs.linuxPackages`) or remove ZFS. This warning may be suppressed by setting `boot.zfs.allowNonLTS = true`. For more options and details, see https://wiki.nixos.org/wiki/ZFS.
