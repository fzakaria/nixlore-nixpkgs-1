From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Sat, 12 Apr 2025 12:01:29 +0000
Message-ID: <389625.rc2040643035@nixpkgs.nixlore.dev>
In-Reply-To: <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r2040643035
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -7,60 +7,68 @@ with pkgs;
> [...]
> -          openjdk = callPackage ../development/compilers/openjdk/generic.nix { inherit featureVersion; };
> +          openjdkLinux =
> +            (callPackage ../development/compilers/openjdk/generic.nix { inherit featureVersion; })
> +            // {
> +              headless = mergeMetaPlatforms openjdkLinuxHeadless openjdkDarwin;
> +            };
> +          openjdkLinuxHeadless = openjdkLinux.override { headless = true; };
> +          openjdkDarwin = (callPackage ../development/compilers/zulu/${featureVersion}.nix { }) // {

Regresses eval: https://github.com/NixOS/nixpkgs/pull/398119
