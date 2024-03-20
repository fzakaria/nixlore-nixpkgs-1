From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 00:09:55 +0000
Message-ID: <296284.rc1531296268@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531287688@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531287688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531296268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/libcxx/fix-libunwind-runtime.patch b/pkgs/development/compilers/llvm/git/libcxx/fix-libunwind-runtime.patch
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/libcxxabi/CMakeLists.txt	2024-03-16 21:47:24.464622055 -0700
> +@@ -47,9 +47,6 @@
> + option(LIBCXXABI_ENABLE_PEDANTIC "Compile with pedantic enabled." OFF)
> + option(LIBCXXABI_ENABLE_WERROR "Fail and stop if a warning is triggered." OFF)
> + option(LIBCXXABI_USE_LLVM_UNWINDER "Build and use the LLVM unwinder." ON)
> +-if (LIBCXXABI_USE_LLVM_UNWINDER AND NOT "libunwind" IN_LIST LLVM_ENABLE_RUNTIMES)
> +-  message(FATAL_ERROR "LIBCXXABI_USE_LLVM_UNWINDER is set to ON, but libunwind is not specified in LLVM_ENABLE_RUNTIMES.")
> +-endif()

we were doing this for libcxxabi thinking it appeared it didn't break anything but it did. the compile succeeded but the flags to link libcxx were getting pulled out of libcxxabi conditionally. so it looked ok but it wasn't. this is what i just fixed in PR https://github.com/NixOS/nixpkgs/pull/292043.
