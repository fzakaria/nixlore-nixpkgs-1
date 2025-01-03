From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Fri, 03 Jan 2025 22:09:00 +0000
Message-ID: <367998.rc1902203185@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1897431500@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1897431500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1902203185
X-GitHub-Login: SomeoneSerge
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

> For other native extensions of pytorch

Well yes we use extensions like torchaudio with the same variant of pytorch we compile it against, incl. the same version of the cuda stack. But I rather meant, other extensions like opencv4, zeromq, etc, etc that use libstdc++.

Bottom line: would be nice for us at some point to investigate moving hasktorch from libtorch-bin to source-build torch
