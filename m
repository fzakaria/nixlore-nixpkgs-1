From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Thu, 25 Jul 2024 18:33:01 +0000
Message-ID: <321026.rc1691959030@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.02959c41b1c1@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.02959c41b1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1691959030
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15880,6 +15880,7 @@ with pkgs;
>    openjdk_headless = jdk_headless;
>  
>    graalvmCEPackages = callPackage ../development/compilers/graalvm/community-edition { };
> +  graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });

I don't like that we have 2 different `graalvmPackages`.

I think since we are introducing Oracle GraamVM again, it is a good time to move everything to `graalvmPackages` and make `graalvmCEPackages` an alias to `graalvmPackages`, and deprecate and eventually remove `graalvmCEPackages`.
