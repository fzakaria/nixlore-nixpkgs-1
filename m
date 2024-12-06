From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Fri, 06 Dec 2024 20:24:25 +0000
Message-ID: <361573.rc1873936774@nixpkgs.nixlore.dev>
In-Reply-To: <361573.rc1873777835@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.rc1873777835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1873936774
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -227,10 +227,23 @@ in
> [...]
> +      allowNonLTSKernels = lib.mkEnableOption ''
> +        usage of ZFS with non-LTS kernels that are likely to become
> +        incompatible, preventing you from updating the system until you switch
> +        to an LTS kernel.
> +
> +        Please see the evaluation warning of the ZFS package for more
> +        information. If you have never seen such a warning, this option very
> +        likely doesn't apply to you.

I get that, yeah, but the thing is that it's hard to do this without duplicating the docstring; requiring updating both places.

Since this only applies to those who attempt to use such a configuration and will have seen the detailed warning, I think its fine this way.
