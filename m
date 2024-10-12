From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Sat, 12 Oct 2024 10:01:25 +0000
Message-ID: <345980.rc1797673628@nixpkgs.nixlore.dev>
In-Reply-To: <345980.patch.067f0b55eeb4@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev> <345980.patch.067f0b55eeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#discussion_r1797673628
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -641,7 +640,10 @@ let
>        NFS_V4_1              = yes;  # NFSv4.1 client support
>        NFS_V4_2              = yes;
>        NFS_V4_SECURITY_LABEL = yes;
> -      NFS_LOCALIO           = whenAtLeast "6.12" yes;
> +
> +      # Fails with
> +      # `fs/nfs/localio.o: relocation R_AARCH64_ADR_PREL_PG_HI21 against symbol `nfs_to' which may bind externally can not be used when making a shared object; recompile with -fPIC`
> +      NFS_LOCALIO           = lib.mkIf (!stdenv.hostPlatform.isAarch64) (whenAtLeast "6.12" yes);

This should probably be in a separate commit, since it's unrelated to Rust?  Otherwise LGTM.
