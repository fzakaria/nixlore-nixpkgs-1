From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: git -> 21.0.0, init 20.1.0-rc1
Date: Fri, 07 Feb 2025 21:01:47 +0000
Message-ID: <378713.rc1947188468@nixpkgs.nixlore.dev>
In-Reply-To: <378713.patch.06f4e972efa3@nixpkgs.nixlore.dev>
References: <378713@nixpkgs.nixlore.dev> <378713.patch.06f4e972efa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378713#discussion_r1947188468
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

This comment could do with refinement; it's not fixing baremetal (baremetal is fine), it's fixing the linux libc-free build.

[Upstream appears to indicate](https://github.com/llvm/llvm-project/pull/125922) a more appropriate fix would be to provide libc headers to the compiler-rt builtins build. I don't know if that's something tractable or not in the various possible useLLVM scenarios. Could use some help from others interested in determining whether/how this might impact other platforms such as Darwin. cc @emilazy when you're back and @Ericson2314.
