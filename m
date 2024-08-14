From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 14 Aug 2024 10:45:31 +0000
Message-ID: <321026.rc1716707720@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1713340240@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1713340240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1716707720
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15879,8 +15879,7 @@ with pkgs;
>    openjdk = jdk;
>    openjdk_headless = jdk_headless;
>  
> -  graalvmCEPackages = callPackage ../development/compilers/graalvm/community-edition { };
> -  graalvm-ce = graalvmCEPackages.graalvm-ce;
> +  graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });

I'm not familiar with scopes and not sure what this means. I tried just removing `recurseIntoAttrs` and things seem to work all the same, so it seems it can be safely dropped?

Is the fact that `pkgs/development/compilers/graalvm/graalvm-oracle/default.nix` uses `graalvmPackages.buildGraalvm` (from the parent "scope"?) problematic?
