From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: fix compiling with llvm
Date: Sun, 28 Jul 2024 01:16:02 +0000
Message-ID: <329823.rc1694040360@nixpkgs.nixlore.dev>
In-Reply-To: <329823.patch.16680a70d735@nixpkgs.nixlore.dev>
References: <329823@nixpkgs.nixlore.dev> <329823.patch.16680a70d735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329823#discussion_r1694040360
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -105,4 +105,6 @@ stdenv.mkDerivation rec {
>      license = with licenses; [ gpl2Only lgpl3Plus gpl3Plus ];
>      maintainers = with maintainers; [ eelco r-burns ];
>    };
> -}
> +} // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
> +  NIX_CFLAGS_COMPILE = "-Wno-unused-private-field";
> +})

I think it'd be better to put these in `env.NIX_CFLAGS_COMPILE`; putting it visibly "inside' the drv rather than down at the bottom.
