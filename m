From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: mark broken on linux 6.6
Date: Tue, 07 Nov 2023 14:10:58 +0000
Message-ID: <266060.rc1384978247@nixpkgs.nixlore.dev>
In-Reply-To: <266060.rc1384935143@nixpkgs.nixlore.dev>
References: <266060@nixpkgs.nixlore.dev> <266060.rc1384935143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266060#discussion_r1384978247
X-GitHub-Login: anthonyroussel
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

Thanks for the review @alyssais 
Indeed I went too fast. I splitted this other Hydra failure for Linux 4.19 in another commit and added described these 2 errors in the commit messages.
Is it okay for you?
