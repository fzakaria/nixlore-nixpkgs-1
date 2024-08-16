From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Fri, 16 Aug 2024 13:10:10 +0000
Message-ID: <333562.rc1719820784@nixpkgs.nixlore.dev>
In-Reply-To: <333562.patch.ab66c4d9f95a@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev> <333562.patch.ab66c4d9f95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#discussion_r1719820784
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19707,6 +19707,7 @@ with pkgs;
>    catboost = callPackage ../development/libraries/catboost {
>      # https://github.com/catboost/catboost/issues/2540
>      cudaPackages = cudaPackages_11;
> +    llvmPackagesCuda = llvmPackages_14;

Yeah ideally we'd accommodate in `cudaPackages` (the same logic that handles gcc version ranges) but admittedly that might take a non-trivial refactoring and it's ok to postpone it. CC @NixOS/cuda-maintainers
