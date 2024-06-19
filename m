From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel: depend exclusively on elfutils
Date: Wed, 19 Jun 2024 17:15:59 +0000
Message-ID: <321078.rc1646531197@nixpkgs.nixlore.dev>
In-Reply-To: <321078.patch.2f3e0581ef13@nixpkgs.nixlore.dev>
References: <321078@nixpkgs.nixlore.dev> <321078.patch.2f3e0581ef13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321078#discussion_r1646531197
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -142,13 +142,23 @@ let
> [...]
> +        libmpc
> +        mpfr
> +        elfutils
> +        zstd
> +        python3Minimal
> +        kmod
> +      ] ++ optional  needsUbootTools ubootTools
> +        ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]

This conditional can also be dropped, actually, we don't have pre-4.16 kernels anymore.
