From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Sat, 18 Jan 2025 01:31:26 +0000
Message-ID: <374694.rc1920922233@nixpkgs.nixlore.dev>
In-Reply-To: <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1920922233
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -42,25 +69,66 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
> [...]
>      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
>    ];
>  
>    strictDeps = true;
> -  doCheck = false; # broken on Apple silicon computers
> +
> +  # Unsupported on non-4K page size kernels (e.g. Apple Silicon)
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Unfortunately there is no way to check the kernel page size here, so people wishing to compile this on Apple Silicon will have to use `.overrideAttrs { doCheck = false; }`.

I think this is the right thing to do, having Hydra run the tests is more valuable than being able to build this package without changes on AS. (Most users won't be impacted since they will just pull the package from the cache anyway. And if you are developing the package on AS, a temporary change to disable the tests should not be that big of a deal. I think this is preferable to requiring developers from every other platform to manually enable the tests instead.)
