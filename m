From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:15:52 +0000
Message-ID: <269452.rc1404398821@nixpkgs.nixlore.dev>
In-Reply-To: <269452.patch.b026c45bf62b@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.patch.b026c45bf62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404398821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -1,222 +1,242 @@
> [...]
> +    # If you don't do this your ZFS builds will fail on any non-standard (e.g.
> +    # clang-built) kernels.
> +    stdenv' = if kernel == null then stdenv else kernel.stdenv;
> +  in
> +
> +  stdenv'.mkDerivation {
> +    name = "zfs-${configFile}-${version}${optionalString buildKernel "-${kernel.version}"}";
> +    inherit version;

If we set name and version, shouldn't we also set pname?
