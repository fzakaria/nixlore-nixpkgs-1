From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common libcxx
Date: Fri, 12 Apr 2024 05:09:07 +0000
Message-ID: <303449.rc1562019330@nixpkgs.nixlore.dev>
In-Reply-To: <303449.patch.782fc2ebac4b@nixpkgs.nixlore.dev>
References: <303449@nixpkgs.nixlore.dev> <303449.patch.782fc2ebac4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303449#discussion_r1562019330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -13,13 +26,33 @@
> [...]
> +      cp -r ${monorepoSrc}/runtimes "$out"
> +    '' + (lib.optionalString (cxxabi == null) ''
> +      cp -r ${monorepoSrc}/libcxxabi "$out"
> +    '')) else src;
> +
> +  cxxabiCMakeFlags = lib.optionals (lib.versionAtLeast release_version "18") [
> +    "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
> +  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [

this logic is not correct. it should look like llvm 18 / git.
```nix
  cxxabiCMakeFlags = [
    "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
    "-DLIBCXXABI_ADDITIONAL_LIBRARIES=unwind"
    "-DLIBCXXABI_USE_COMPILER_RT=ON"
  ] ++ lib.optionals stdenv.hostPlatform.isWasm [
    "-DLIBCXXABI_ENABLE_THREADS=OFF"
    "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
  ] ++ lib.optionals (!enableShared) [
    "-DLIBCXXABI_ENABLE_SHARED=OFF"
  ];
```

however, that will cause rebuilds for llvm 12-17. to avoid rebuilds, something like:

```nix
  cxxabiCMakeFlags = lib.optionals (version >= 18)  [
    "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
    (if version >= 18
    then "-DLIBCXXABI_ADDITIONAL_LIBRARIES=unwind"
    else "-DLIBCXXABI_USE_LLVM_UNWINDER=ON")
    "-DLIBCXXABI_USE_COMPILER_RT=ON"
  ] ++ lib.optionals stdenv.hostPlatform.isWasm [
    "-DLIBCXXABI_ENABLE_THREADS=OFF"
    "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
  ] ++ lib.optionals (!enableShared) [
    "-DLIBCXXABI_ENABLE_SHARED=OFF"
  ];
```

fixing `(version >= 18)` to use the correct  functions / logic.  then, perhaps in a later change, remove the conditionals and have llvm 12-17 use the same flags as 18+, or don't.
