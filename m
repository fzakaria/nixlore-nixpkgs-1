From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Mon, 12 Aug 2024 08:19:31 +0000
Message-ID: <321026.rc1713340240@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.02959c41b1c1@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.02959c41b1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1713340240
X-GitHub-Login: thiagokokada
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

I don't like the usage of `recurseIntoAttrs` here, we probably need to introduce a scope inside `graalvmPackages` to ensure that all packages are build with the same scope.
