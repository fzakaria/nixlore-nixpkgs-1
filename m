From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Thu, 26 Dec 2024 00:11:41 +0000
Message-ID: <367998.rc1897512195@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1897431500@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1897431500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1897512195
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

AFAIK `python3Packages.torch` uses pre-cxx11 ABI. It needs the extra option for compiling and linking.
So it uses the libtorch.
