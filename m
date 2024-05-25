From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 09:35:56 +0000
Message-ID: <313152.rc1614508217@nixpkgs.nixlore.dev>
In-Reply-To: <313152.r2078874103@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.r2078874103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614508217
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

```suggestion
      makeOverridableMavenPackage = build-package: args:
```

This is the inner function defined in [build-package.nix](https://github.com/NixOS/nixpkgs/blob/9afdbac2607dea457bccb888c73e01445b253358/pkgs/development/tools/build-managers/apache-maven/build-package.nix), right? We may want to be clear about that, and if you want to be even clearer, rename the file and the function to `mavenRecipe` (because recipes is what we call functions that produce derivations). Using `args` also matches the `@args` in build-package (which we may want to move to [the front](https://github.com/NixOS/nixpkgs/blob/9afdbac2607dea457bccb888c73e01445b253358/pkgs/development/tools/build-managers/apache-maven/build-package.nix#L6) for clarity).
