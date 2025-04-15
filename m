From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Tue, 15 Apr 2025 01:32:15 +0000
Message-ID: <398727.rc2043294788@nixpkgs.nixlore.dev>
In-Reply-To: <398727.patch.c4c5d25f13ba@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.patch.c4c5d25f13ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2043294788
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

Let's add a comment here to explain what this is useful for. I plan on documenting LLVM in nixpkgs so having a comment for reference will be helpful.
