From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Thu, 30 May 2024 15:09:32 +0000
Message-ID: <315286.rc1620916533@nixpkgs.nixlore.dev>
In-Reply-To: <315286.rc1617699522@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev> <315286.rc1617699522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#discussion_r1620916533
X-GitHub-Login: rhelmot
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

I don't think that conclusion is correct. I have yet to find a package that cannot be built against libcxxabi on FreeBSD, and I was building whole desktop environments out of nixpkgs before I switched to trying to get stuff merged.

The only situation in which you would absolutely need libcxxrt would be if you're trying to ingest and patch a binary built for non-nix FreeBSD, in which case you can't use standard nix libcxxrt because of the above symbol versioning problem. When that situation happens (rust bootstrap being the primary example right now)  it is not actually a problem if you just use libcxx with this PR applied and then supply freebsd libcxxrt as a build input. That library plays just fine with existing nixpkgs libcxx as built for libcxxabi. The only weird part of this arrangement is that you have libc++abi.so and libcxxrt.so loaded into the same process space, but I have yet to see this actually cause problems.

I am willing to be swayed on this patch, but I will need at least one of the following:

1. An explanation of why it's bad to have libc++abi.so and libcxxrt.so loaded into the same process space, as per my plan for binary patching, or
2. An example of a package which cannot build from source in nixpkgs without libcxxrt. Based on grep, there are none, but I might be missing something.
