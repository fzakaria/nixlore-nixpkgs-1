From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Tue, 15 Apr 2025 01:59:53 +0000
Message-ID: <398727.rc2043342286@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2043294788@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2043294788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2043342286
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -218,6 +220,13 @@ let
> [...]
>  
> +      systemLibcxxClang = wrapCCWith rec {
> +        cc = tools.clang-unwrapped;
> +        libcxx = darwin.libcxx;
> +        extraPackages = [ targetLlvmLibraries.compiler-rt ];
> +        extraBuildCommands = mkExtraBuildCommands cc;
> +      };
> +

It may be, the logic won't be implemented in that PR. However, that PR does form the basis. Another possibility is when I refactor `pkgs/development/compilers/llvm/common/default.nix`, a special function could be provided to easily create a LLVM/Clang CC wrapper.
