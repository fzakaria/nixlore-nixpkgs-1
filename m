From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Tue, 19 Mar 2024 09:38:44 +0000
Message-ID: <296867.rc1530025548@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1530025548
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -598,6 +694,16 @@ let
>        CRYPTO_DRBG_HASH                 = yes;
>        CRYPTO_DRBG_CTR                  = yes;
>  
> +      # Enable KFENCE
> +      # See: https://docs.kernel.org/dev-tools/kfence.html
> +      KFENCE                           = whenAtLeast "5.12" yes;

Some of these security options are already enabled in the hardened kernel config(KFENCE, PAGE_POISONING, SLS...), if they are being enabled by default they should probably be removed from there.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/hardened/config.nix
