From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.AlienLibGumbo: fix build
Date: Tue, 27 May 2025 02:38:43 +0000
Message-ID: <411028.rc2108039877@nixpkgs.nixlore.dev>
In-Reply-To: <411028.rc2108006607@nixpkgs.nixlore.dev>
References: <411028@nixpkgs.nixlore.dev> <411028.rc2108006607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411028#discussion_r2108039877
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -456,6 +456,8 @@ with self;
>        url = "mirror://cpan/authors/id/R/RU/RUZ/Alien-LibGumbo-0.05.tar.gz";
>        hash = "sha256-D76RarEfaA5cKM0ayAA3IyPioOBq/8bIs2J5/GTXZRc=";
>      };
> +    # Fix linker detection broken by exported LD (see nixpkgs#9f2a89f)
> +    preBuild = "unset LD";

1. `export LD`
2. Use `lib.getExe'`
