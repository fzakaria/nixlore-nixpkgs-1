From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: patch the path to llvm-strip instead of using `/usr/bin/strip` on darwin
Date: Fri, 06 Dec 2024 12:30:07 +0000
Message-ID: <362388.rc1873262853@nixpkgs.nixlore.dev>
In-Reply-To: <362388.patch.464187c4869b@nixpkgs.nixlore.dev>
References: <362388@nixpkgs.nixlore.dev> <362388.patch.464187c4869b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362388#discussion_r1873262853
X-GitHub-Login: alyssais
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

Shouldn't this be llvmShared, so we don't end up referencing multiple LLVMs?

(Would appreciate input from somebody who understands all the LLVMs involved here better than me.)
