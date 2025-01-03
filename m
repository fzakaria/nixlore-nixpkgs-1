From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Fri, 03 Jan 2025 06:23:53 +0000
Message-ID: <367998.rc1901499315@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1897431500@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1897431500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1901499315
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -144090,275 +144090,89 @@ self: {
> [...]
> +     }) ({
> +       c10 = pkgs.libtorch-bin;
> +       torch_cpu = pkgs.libtorch-bin;
> +       torch = pkgs.libtorch-bin;
> +     } // lib.optionalAttrs (pkgs.config.cudaSupport) {
> +       torch_cuda = pkgs.libtorch-bin;
> +     });
> +

For other native extensions of pytorch, we need to add a cmake option not to use cxx11-abi, otherwise symbol conflicts will occur.
gcc and clang use cxx11-abi by default. 
I think it's good that cxx11-abi libtorch is the default, because users don't have to specify any options.
I don't think libtorch users are also native extension users, so I'm not sure if the two options are necessary.
