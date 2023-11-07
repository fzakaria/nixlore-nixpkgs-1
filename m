From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: mark broken on linux 6.6
Date: Tue, 07 Nov 2023 13:42:42 +0000
Message-ID: <266060.rc1384935143@nixpkgs.nixlore.dev>
In-Reply-To: <266060.patch.44964d292099@nixpkgs.nixlore.dev>
References: <266060@nixpkgs.nixlore.dev> <266060.patch.44964d292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266060#discussion_r1384935143
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -16,7 +16,11 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-error=sign-compare";
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error"
> +    "-Wno-error=discarded-qualifiers" # for Linux 4.19 compatibility
> +    "-Wno-error=sign-compare"
> +  ];

This seems like an unrelated change?

Could you split it into another PR, or at least another commit, and describe it in the commit message?
