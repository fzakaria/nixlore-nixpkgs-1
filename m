From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Tue, 28 May 2024 18:42:16 +0000
Message-ID: <315286.rc1617746675@nixpkgs.nixlore.dev>
In-Reply-To: <315286.rc1617699522@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev> <315286.rc1617699522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#discussion_r1617746675
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -124,33 +107,28 @@ stdenv.mkDerivation (rec {
> [...]
> +
> +  buildInputs = lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [ libunwind ];
> +
> +  # vanilla FreeBSD uses libcxxrt to provide the cxxabi functionality, where
> +  # nixpkgs is using the libc++abi bundled with LLVM.
> +  postInstall = lib.optionalString (stdenv.hostPlatform.isFreeBSD) ''
> +    ${lib.optionalString enableShared ''ln -s libc++abi.so $out/lib/libcxxrt.so''}
> +    ln -s libc++abi.a $out/lib/libcxxrt.a

linking both libc++abi and libcxxrt seems wrong as they are providing the same symbols.
