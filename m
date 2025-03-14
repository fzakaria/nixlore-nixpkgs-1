From: "25pwn" <25pwn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlir: missing `libMLIR.so`
Date: Fri, 14 Mar 2025 07:01:06 +0000
Message-ID: <389430.c2723816607@nixpkgs.nixlore.dev>
In-Reply-To: <389430@nixpkgs.nixlore.dev>
References: <389430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389430#issuecomment-2723816607
X-GitHub-Login: 25pwn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this to build LLVM:
```nix
llvmPackages = pkgs.llvmPackages_19.override (p: {
    devExtraCmakeFlags = [
    "-DLLVM_BUILD_LLVM_DYLIB=ON"
    "-DLLVM_DYLIB_COMPONENTS=all"
    ];
});
```

and there is a `libMLIR.so`
```
$ find /nix/store -name "libMLIR.so"
/nix/store/nykkp6d6pmy9m93qipbi15ypkzjl6pkp-mlir-19.1.7/lib/libMLIR.so
```
