From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: mitigate broken ASLR on >=2MB libraries
Date: Sun, 11 Feb 2024 17:29:53 +0000
Message-ID: <288073.rc1485633418@nixpkgs.nixlore.dev>
In-Reply-To: <288073.rc1485626521@nixpkgs.nixlore.dev>
References: <288073@nixpkgs.nixlore.dev> <288073.rc1485626521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288073#discussion_r1485633418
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

> Can you set the mitigation conditionally based on the kernel version?

Fixed.

> Also... wasn't this fixed in recent kernels?

https://github.com/torvalds/linux/commit/4ef9ad19e17676b9ef071309bc62020e2373705d
Oops, is it this patch?
