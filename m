From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 19 Jun 2024 13:23:34 +0000
Message-ID: <321026.rc1646197961@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.02959c41b1c1@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.02959c41b1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1646197961
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16078,9 +16078,12 @@ with pkgs;
> [...]
>    openjdk_headless = jdk_headless;
>  
> +  graalvmPackages =
> +    recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
>    graalvmCEPackages =
>      recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition { });
>    graalvm-ce = graalvmCEPackages.graalvm-ce;
> +  graalvm-oracle = callPackage ../development/compilers/graalvm/oracle { };

This used to be called GraalVM EE, now just "Oracle GraalVM". Maybe `oracle-graalvm` would be a better name here?
