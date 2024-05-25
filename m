From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 10:00:04 +0000
Message-ID: <313152.rc1614525737@nixpkgs.nixlore.dev>
In-Reply-To: <313152.rc1614508217@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.rc1614508217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614525737
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -35,9 +35,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  passthru.buildMavenPackage = callPackage ./build-package.nix {
> -    maven = finalAttrs.finalPackage;
> -  };
> +  passthru =
> +    let
> +      makeOverridableMavenPackage = f: origArgs:

@roberth argues we may want a more specific names for the argument, such as `mavenArgs`.
