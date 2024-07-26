From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Fri, 26 Jul 2024 17:27:34 +0000
Message-ID: <329272.rc1693382887@nixpkgs.nixlore.dev>
In-Reply-To: <329272.rc1688815178@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.rc1688815178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1693382887
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -26,9 +26,11 @@ let
>        preBuild = ''
>          # Set project name, otherwise defaults to directory name
>          echo -e '\nrootProject.name = "${pname}"' >> settings.gradle
> +        ${args.preBuild or ""}
>        '';
>  
> -      gradleFlags = [ "-PGHIDRA_INSTALL_DIR=${ghidra}/lib/ghidra" ];
> +      gradleBuildTask = args.gradleBuildTask or "buildExtension";

I wish #315672 got merged before the refactor so we could get some more realistic users of the builder in nixpkgs.
