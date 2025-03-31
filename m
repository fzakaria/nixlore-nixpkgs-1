From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Mon, 31 Mar 2025 00:42:26 +0000
Message-ID: <330037.rc2020303012@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc1928279262@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc1928279262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r2020303012
X-GitHub-Login: mildsunrise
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

I'm pretty sure Gentoo didn't actually drop these symlinks, it's just that they are now part of the [recommended setup by LLVM](https://reviews.llvm.org/D108416) and they are provided as [a separate Gentoo package](https://packages.gentoo.org/packages/llvm-runtimes/libgcc) that the rust one depends on. I think we should follow this setup and provide (symlinked) libgcc_s on LLVM stdenvs. This isn't just a rustc problem, libgcc_s is also depended upon by glibc (in the form of hardcoded dlopens), and given libgcc_s is required by LSB, I think the most sensible option is the one LLVM recommends.

(edit: seems like I was reading an [older version](https://reviews.llvm.org/D106703) of the LLVM patch where libgcc_s was indeed symlinked to libunwind, which was to be augmented with the extra symbols from compiler-rt. when it was decided to move this system to its own module (llvm-libgcc) I think this was no longer the case. doesn't really change much IMO but just to prevent confusion)
