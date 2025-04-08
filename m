From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Tue, 08 Apr 2025 09:53:22 +0000
Message-ID: <389625.rc2032830737@nixpkgs.nixlore.dev>
In-Reply-To: <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r2032830737
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -7,60 +7,68 @@ with pkgs;
> [...]
> -          else
> -            ../development/compilers/semeru-bin/jdk-darwin.nix
> -        ) { }
> +        let
> +          semeruLinux = callPackage ../development/compilers/semeru-bin/jdk-linux.nix { };
> +          semeruDarwin = callPackage ../development/compilers/semeru-bin/jdk-darwin.nix { };
> +        in
> +        lib.mapAttrs (name: drv: mkLinuxDarwin drv semeruDarwin.${name}) semeruLinux

same here
