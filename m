From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Drop dependency on target through libbfd
Date: Thu, 14 Nov 2024 17:02:54 +0000
Message-ID: <355532.rc1842597360@nixpkgs.nixlore.dev>
In-Reply-To: <355532.patch.7903d0b711ec@nixpkgs.nixlore.dev>
References: <355532@nixpkgs.nixlore.dev> <355532.patch.7903d0b711ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355532#discussion_r1842597360
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -375,8 +375,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # than through a build of BFD to break the dependency of clang on the target
> +    # triple. The result of this is that a single clang build can be used for
> +    # multiple targets. (Tar will exit with an error if there are no matches).
> +    "-DLLVM_BINUTILS_INCDIR=${runCommand "libbfd-plugin-api" {} ''
> +      mkdir -p $out
> +      tar --directory=$out --extract --file=${libbfd.src} --strip-components=1 \
> +        --wildcards '*'/include/plugin-api.h
> +    ''}/include"

Please move this to `libbfd` so that the interface separation is clearer and we can do, say, `"-DLLVM_BINUTILS_INCDIR=${libbfd.plugin-api-dev}"`.
