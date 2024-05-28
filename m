From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Tue, 28 May 2024 17:59:30 +0000
Message-ID: <315286.rc1617699522@nixpkgs.nixlore.dev>
In-Reply-To: <315286.patch.490b77108a02@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev> <315286.patch.490b77108a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#discussion_r1617699522
X-GitHub-Login: rrbutani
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

The comment added in #311777 read:
```nix
# note: our setup using libcxxabi instead of libcxxrt on FreeBSD diverges from
# normal FreeBSD. This may cause issues with binary patching down the line.
# If this becomes an issue, try adding as symlink libcxxrt.so -> libc++abi.so
```

This looks fine regardless; I'm just curious: @rhelmot did y'all end up running into programs that expect `libcxxrt.{so,a}` or is this a proactive change?
