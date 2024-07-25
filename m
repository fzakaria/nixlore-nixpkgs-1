From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Thu, 25 Jul 2024 19:32:42 +0000
Message-ID: <321026.rc1692021854@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1691959030@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1691959030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1692021854
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15880,6 +15880,7 @@ with pkgs;
>    openjdk_headless = jdk_headless;
>  
>    graalvmCEPackages = callPackage ../development/compilers/graalvm/community-edition { };
> +  graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });

I can do that, but can you be more specific? Do we want `graalvmPackages` to temporarily be the CE packages and also `graalvmPackages.oracle` + `graalvmPackages.ce` as the long-term, stable names?

Do we also want this nesting for JDK packages or is `pkgs.oracle-graalvm` fine as it is in the current version of the PR?
