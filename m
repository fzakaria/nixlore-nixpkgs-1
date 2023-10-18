From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai-triton: narrow the definition of broken
Date: Wed, 18 Oct 2023 13:43:39 +0000
Message-ID: <261654.rc1363909375@nixpkgs.nixlore.dev>
In-Reply-To: <261654.rc1363586215@nixpkgs.nixlore.dev>
References: <261654@nixpkgs.nixlore.dev> <261654.rc1363586215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261654#discussion_r1363909375
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/llvm.nix b/pkgs/development/python-modules/openai-triton/llvm.nix
> @@ -67,24 +68,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        ++ lib.optionals stdenv.isAarch64 [ "AArch64" ]
> +        ++ lib.optionals stdenv.isx86_64 [ "X86" ];
> +    in
> +    [
> +      "-DLLVM_TARGETS_TO_BUILD=${lib.concatStringsSep ";" llvmTargets}"
> +      "-DLLVM_ENABLE_PROJECTS=llvm;mlir"
> +      "-DLLVM_INSTALL_UTILS=ON"
> +    ] ++ lib.optionals (buildDocs || buildMan) [

Fixed in latest -- inlined it into the string ;)
