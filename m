From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Thu, 26 Dec 2024 00:25:40 +0000
Message-ID: <367998.rc1897515378@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1897431500@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1897431500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1897515378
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

It is related to this issue.
https://github.com/pytorch/pytorch/issues/102142
https://discuss.pytorch.org/t/as-i-downloaded-libtorch-i-have-two-choices-pre-cxx11-abi-and-cxx11-abi-the-question-is-that-what-is-the-difference-between-them/159473
