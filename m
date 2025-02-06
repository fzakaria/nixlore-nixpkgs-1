From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Thu, 06 Feb 2025 11:13:07 +0000
Message-ID: <330037.rc1944543347@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc1928279262@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc1928279262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r1944543347
X-GitHub-Login: alyssais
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

I think the best way forward here would be to ask the author of the Gentoo change how come they were able to drop the hack.
