From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Fri, 24 Jan 2025 14:56:38 +0000
Message-ID: <330037.rc1928822103@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc1928279262@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc1928279262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r1928822103
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -33,6 +33,16 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
> [...]
> +
> +      ldflags =
> +        lib.optionalString (rustc-unwrapped.stdenv.targetPlatform.useLLVM or false)
> +          "-rpath ${rustc-unwrapped.llvmPackages.libunwind}/lib -L ${
> +            runCommand "libunwind-libgcc" { } ''
> +              mkdir -p $out/lib
> +              ln -s ${rustc-unwrapped.llvmPackages.libunwind}/lib/libunwind.so $out/lib/libgcc_s.so
> +              ln -s ${rustc-unwrapped.llvmPackages.libunwind}/lib/libunwind.so $out/lib/libgcc_s.so.1

I don't fully remember why but I know it's the same reason as why we need https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/compilers/rust/rustc.nix#L350-L358
