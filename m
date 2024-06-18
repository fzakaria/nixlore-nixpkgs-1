From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce 10.13 xnu
Date: Tue, 18 Jun 2024 16:15:05 +0000
Message-ID: <273016.rc1644739496@nixpkgs.nixlore.dev>
In-Reply-To: <273016.rc1627127989@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev> <273016.rc1627127989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1644739496
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
> @@ -0,0 +1,165 @@
> [...]
> +    substituteInPlace makedefs/MakeInc.top \
> +      --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
> +
> +    substituteInPlace libkern/kxld/Makefile \
> +      --replace-fail "-Werror " ""
> +
> +    substituteInPlace SETUP/kextsymboltool/Makefile \
> +      --replace-fail "-lstdc++" "-lc++ -lc++abi"

I did some spelunking on this because it doesn't seem to be documented anywhere.

The `-lstdc++` flag [gets rewritten to `OPT_Z_reserved_lib_stdcxx`](https://github.com/llvm/llvm-project/blob/llvmorg-18.1.7/clang/lib/Driver/Driver.cpp#L458-L463).
[The reserved lib option is handled](https://github.com/llvm/llvm-project/blob/llvmorg-18.1.7/clang/lib/Driver/ToolChains/CommonArgs.cpp#L436-L437) and [depending on the `-stdlib` option it can be rewritten as `-lc++`](https://github.com/llvm/llvm-project/blob/main/clang/lib/Driver/ToolChain.cpp#L1284-L1285).
