From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Tue, 15 Apr 2025 01:57:30 +0000
Message-ID: <398727.rc2043340414@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2043294788@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2043294788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2043340414
X-GitHub-Login: reckenrode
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

Sure. It would be cool if this were something that could be controlled by https://github.com/NixOS/nixpkgs/pull/365057.
