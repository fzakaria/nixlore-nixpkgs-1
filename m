From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: patch the path to llvm-strip instead of using `/usr/bin/strip` on darwin
Date: Fri, 06 Dec 2024 12:51:57 +0000
Message-ID: <362388.rc1873288459@nixpkgs.nixlore.dev>
In-Reply-To: <362388.rc1873262853@nixpkgs.nixlore.dev>
References: <362388@nixpkgs.nixlore.dev> <362388.rc1873262853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362388#discussion_r1873288459
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -227,6 +227,13 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      # export VERBOSE=1
> +  '' + lib.optionalString stdenv.targetPlatform.isDarwin ''
> +    # Replace hardcoded path to strip with llvm-strip
> +    # https://github.com/NixOS/nixpkgs/issues/299606
> +    substituteInPlace compiler/rustc_codegen_ssa/src/back/link.rs \
> +      --replace-fail \
> +        'let stripcmd = if cfg!(target_os = "macos") { "/usr/bin/strip" } else { "strip" };' \
> +        'let stripcmd = "${lib.getExe' llvmPackages.llvm "llvm-strip"}";'

> could we punt on understanding the LLVMs and just use `${lib.getExe' stdenv.cc "strip"}` ?

eh, maybe that is even worse due to the symlinks. disregard.
