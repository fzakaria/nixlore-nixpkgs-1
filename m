From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Thu, 30 May 2024 15:29:23 +0000
Message-ID: <315286.rc1620958258@nixpkgs.nixlore.dev>
In-Reply-To: <315286.rc1617699522@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev> <315286.rc1617699522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#discussion_r1620958258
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

yeah, i don't think that building packages is really the issue it is that it is not ABI compatible due to the missing symbols. given that and the weird thing you're doing building rust or rust bootstrap and how trivial it is to use libcxxrt over libcxxabi was what swayed my opinion. removing all the external cxxabi / libcxxrt code from llvm.libcxx is something i'd like to see i just think it's not the correct option for freebsd.

yeah -- having two libraries with the same symbols is problematic as the behaviour can change based on the order the libraries get loaded and how the symbols get bound. you probably don't want code passing objects between libraries that get allocated with `new` from libcxxabi and `delete` from libcxxrt. not saying it is not possible to have shared objects with the same symbols co-exist in the same address space but you're not really making a strong argument why you need to do it.

anyway -- freebsd is your mess. i've said more than i want to say about this code so i'm going to check out.  good luck!
