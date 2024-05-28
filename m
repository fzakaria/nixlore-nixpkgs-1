From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates 2024-05-27 (incl 6.10-rc1)
Date: Tue, 28 May 2024 09:42:59 +0000
Message-ID: <315121.rc1616923124@nixpkgs.nixlore.dev>
In-Reply-To: <315121.patch.9f18414c6b7d@nixpkgs.nixlore.dev>
References: <315121@nixpkgs.nixlore.dev> <315121.patch.9f18414c6b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315121#discussion_r1616923124
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -927,8 +929,9 @@ let
>        # i686 issues: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-812106375
>        useZstd = stdenv.buildPlatform.is64bit && versionAtLeast version "5.9";
>      in {
> -      KERNEL_XZ            = mkIf (!useZstd) yes;
> -      KERNEL_ZSTD          = mkIf useZstd yes;
> +      KERNEL_UNCOMPRESSED  = mkIf stdenv.hostPlatform.isRiscV yes;

A comment on the rationale for riscv may be useful here.
