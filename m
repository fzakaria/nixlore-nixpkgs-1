From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 27 Mar 2024 19:54:00 +0000
Message-ID: <296284.rc1541941655@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1541941655
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/libcxx/default.nix b/pkgs/development/compilers/llvm/18/libcxx/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  # Note: useLLVM is likely false for Darwin but true under pkgsLLVM
> +  useLLVM = stdenv.hostPlatform.useLLVM or false;
> +
> +  cxxabiCMakeFlags = [
> +    "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
> +  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
> +    "-DLIBCXXABI_ADDITIONAL_LIBRARIES=unwind"

```suggestion
    "-DLIBCXXABI_ADDITIONAL_LIBRARIES=unwind"
    "-DLIBCXXABI_USE_COMPILER_RT=ON"
```
