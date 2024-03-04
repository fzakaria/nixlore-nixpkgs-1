From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: mitigate broken ASLR on >=2MB libraries
Date: Mon, 04 Mar 2024 12:36:36 +0000
Message-ID: <288073.rc1511099255@nixpkgs.nixlore.dev>
In-Reply-To: <288073.rc1485626521@nixpkgs.nixlore.dev>
References: <288073@nixpkgs.nixlore.dev> <288073.rc1485626521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288073#discussion_r1511099255
X-GitHub-Login: Ma27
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

AFAIU the increase by 4bit for x86_64-linux won't account for the entire loss, correct? That's how I understand the article at least:

> It won’t address partial overwites becoming more deterministic though [...]

Anyways, did someone ask upstream for feedback already?
