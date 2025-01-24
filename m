From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 04:54:45 +0000
Message-ID: <365057.rc1928086766@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927901973@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927901973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928086766
X-GitHub-Login: RossComputerGuy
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

Yes this works, I'm kinda thinking of dropping the `useLLVMLibcxx` attribute and making an override of the stdenv be required but it is handy to be able to switch it easily.
