From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: mitigate broken ASLR on >=2MB libraries
Date: Sun, 11 Feb 2024 18:52:18 +0000
Message-ID: <288073.rc1485645212@nixpkgs.nixlore.dev>
In-Reply-To: <288073.rc1485626521@nixpkgs.nixlore.dev>
References: <288073@nixpkgs.nixlore.dev> <288073.rc1485626521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288073#discussion_r1485645212
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -590,6 +590,23 @@ let
>        CRYPTO_DRBG_HASH                 = yes;
>        CRYPTO_DRBG_CTR                  = yes;
>  
> +      # Set ARCH_MMAP_RND_{COMPAT_,}BITS to the maximum to regain ASLR entropy
> +      # https://zolutal.github.io/aslrnt/
> +      # https://git.launchpad.net/~ubuntu-kernel/ubuntu/+source/linux/+git/noble/commit/?h=master-next&id=760c2b1fa1f5e95be1117bc7b80afb8441d4b002
> +      ARCH_MMAP_RND_BITS = with stdenv.hostPlatform; mkMerge [

it looks like next stable kernels are also getting this patch

https://lore.kernel.org/all/ZamGsyJ5JTQ9GYNL@casper.infradead.org/T/#mf00cba2a41cb6a911b49dff4afa125ac6194b120

so we won't need to increase `ARCH_MMAP_RND_COMPAT_BITS`

64bit ASLR entropy are still reduced by 9 bits, though
