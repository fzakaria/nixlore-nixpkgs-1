From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:04:20 +0000
Message-ID: <365057.rc1927901973@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927901973
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
> @@ -27,7 +27,7 @@
>  
>    # Build with libc++ (LLVM) rather than stdlibc++ (GCC).
>    # This is experimental and not all features work.
> -  useLLVMLibcxx ? clangStdenv.hostPlatform.isDarwin,
> +  useLLVMLibcxx ? clangStdenv.hostPlatform.cxxlib == "libcxx",

This is a bit confusing, since `clangStdenv` is precisely the one that doesn’t use `libc++` by default. But I guess you could override it? (Does it work?)
