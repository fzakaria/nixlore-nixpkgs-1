From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Mon, 22 Apr 2024 22:04:12 +0000
Message-ID: <305876.rc1575403962@nixpkgs.nixlore.dev>
In-Reply-To: <305876.patch.dc240c816ec8@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev> <305876.patch.dc240c816ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#discussion_r1575403962
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -67,6 +67,7 @@ let
>  
>    cxxCMakeFlags = [
>      "-DLIBCXX_CXX_ABI=${cxxabiName}"
> +    "-DLIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON"

I _think_ this option isn't meaningful when _not_ using `libcxxabi` (`libcxx-abi-static-objects` [here](https://github.com/llvm/llvm-project/blob/2e7bd22b37cd6f4e266d0512220b983144d9be0b/libcxx/src/CMakeLists.txt#L317-L320) will be [empty](https://github.com/llvm/llvm-project/blob/57c7bb3ec89565c68f858d316504668f9d214d59/libcxx/cmake/Modules/HandleLibCXXABI.cmake#L111-L130))?

It doesn't hurt though so maybe not worth gating/moving to `cxxabiCMakeFlags`.

EDIT: missed your last comment re: older LLVM versions; please disregard
