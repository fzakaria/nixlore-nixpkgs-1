From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Fri, 26 Jul 2024 16:32:25 +0000
Message-ID: <329272.rc1693328229@nixpkgs.nixlore.dev>
In-Reply-To: <329272.rc1688815178@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.rc1688815178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1693328229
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

It is the default in the support file that the Ghidra docs specify as a required build file for all extension:
 https://github.com/NationalSecurityAgency/ghidra/blob/2517a3234822de74e05e642a55f79d8f3b4c5198/Ghidra/RuntimeScripts/Common/support/buildExtension.gradle#L18
 
 Unfortunately their internal extensions aren't bound by this convention
