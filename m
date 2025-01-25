From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Sat, 25 Jan 2025 04:02:31 +0000
Message-ID: <330037.rc1929464460@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc1928279262@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc1928279262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r1929464460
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

> I'm still a bit confused by this as it seems this is no longer used by Gentoo in newer versions. How are they mitigating it nowadays?

Looks like it might be setting a specific flag at compile time?

> This is most definitely a hack, and avoiding the root problem of rustc requesting the library, so it'd be nice to see some alternatives. Looking around a few threads myself, it seems a solution may be to actually target the musl abi instead of GNU -- as said [here](https://github.com/rust-lang/rust/issues/119504#issuecomment-1873544519). We may also be able to repurpose some of the patches from distributions like Alpine that target rustc itself

Looks like Gentoo doesn't do this and I think using musl is just as much of a hack as symlinking stuff is.
