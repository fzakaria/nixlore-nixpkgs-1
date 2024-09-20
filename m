From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Fri, 20 Sep 2024 08:15:28 +0000
Message-ID: <341855.rc1768190019@nixpkgs.nixlore.dev>
In-Reply-To: <341855.patch.ddafd4b14a91@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev> <341855.patch.ddafd4b14a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#discussion_r1768190019
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -14,7 +14,12 @@
> [...]
>    llvmVersions ? { },
> -}:
> +  # Allows passthrough to packages via newScope in ./common/default.nix.
> +  # This makes it possible to do
> +  # `(llvmPackages.override { <someLlvmDependency> = bar; }).clang` and get
> +  # an llvmPackages whose packages are overridden in an internally consistent way.
> +  ...
> +}@packageSetArgs:

Just realising this should probably be called packageArgs rather than packageSet args, since llvm/default.nix is not itself a packageSet; will rename.
