From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel: depend exclusively on elfutils
Date: Wed, 19 Jun 2024 17:23:25 +0000
Message-ID: <321078.rc1646536720@nixpkgs.nixlore.dev>
In-Reply-To: <321078.rc1646531197@nixpkgs.nixlore.dev>
References: <321078@nixpkgs.nixlore.dev> <321078.rc1646531197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321078#discussion_r1646536720
X-GitHub-Login: philiptaron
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

Thanks, did so in a follow-on commit.
