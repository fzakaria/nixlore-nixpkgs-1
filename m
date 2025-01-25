From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Sat, 25 Jan 2025 04:18:03 +0000
Message-ID: <330037.rc1929466614@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc1928279262@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc1928279262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r1929466614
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

> > Looks like it might be setting a specific flag at compile time?
> 
> Shouldn't we be using that instead then?

We should, I remember trying it before and it didn't work.

> > I think using musl is just as much of a hack as symlinking stuff is.
> 
> If Musl is the intended target for non-GNU userlands -- as the Rust developer above said -- I'm not sure how that even approaches renaming a library to pretend to be another one. These are _not_ ABI compatible, and if rustc is requesting them, I'd imagine it probably has a reason to and this could easily lead to breakages when the library is actually _used_ and not just linked. If it doesn't have a reason to, this is most definitely an upstream bug or an issue with our configuration...and I'm leaning towards it being latter since AFAICT, literally no other distribution uses this method, including the one we originally sourced this hack from

The *other* "option" is waiting for LLVM to land the LLVM ABI but that implies the LLVM libc.
