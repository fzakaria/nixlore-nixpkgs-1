From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: git -> 21.0.0, init 20.1.0-rc1
Date: Fri, 07 Feb 2025 21:12:53 +0000
Message-ID: <378713.rc1947203282@nixpkgs.nixlore.dev>
In-Reply-To: <378713.rc1947188468@nixpkgs.nixlore.dev>
References: <378713@nixpkgs.nixlore.dev> <378713.rc1947188468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378713#discussion_r1947203282
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -1073,7 +1086,12 @@ let
>            url = "https://github.com/llvm/llvm-project/pull/99837/commits/14ae0a660a38e1feb151928a14f35ff0f4487351.patch";
>            hash = "sha256-JykABCaNNhYhZQxCvKiBn54DZ5ZguksgCHnpdwWF2no=";
>            relative = "compiler-rt";
> -        });
> +        })
> +        # Fixes baremetal

Another issue here:

```
nix eval nixpkgs/master#llvmPackages_git.compiler-rt
«error: path '/nix/store/54xn52z7jbib8ryvz6bw244ia34g5hw3-source/pkgs/development/compilers/llvm/git/compiler-rt/libc-free.patch' does not exist»
```
