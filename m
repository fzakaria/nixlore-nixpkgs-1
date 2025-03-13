From: "25pwn" <25pwn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlir: missing `libMLIR.so`
Date: Thu, 13 Mar 2025 06:19:03 +0000
Message-ID: <389430.c2720098980@nixpkgs.nixlore.dev>
In-Reply-To: <389430@nixpkgs.nixlore.dev>
References: <389430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389430#issuecomment-2720098980
X-GitHub-Login: 25pwn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert in llvm or packaging it so I'm not 100% sure. However, they do exist on fedora builds, and I don't see any MLIR-specific patches in fedora's [sources](https://src.fedoraproject.org/rpms/llvm/tree/rawhide). I'm not sure which exact cmake flags are required.

From:
- [D73130](https://reviews.llvm.org/D73130)
- [D79067](https://reviews.llvm.org/D79067)
- [fedora's llvm.spec](https://src.fedoraproject.org/rpms/llvm/blob/rawhide/f/llvm.spec)

I think [`LLVM_BUILD_LLVM_DYLIB=ON` and modifying `LLVM_DYLIB_COMPONENTS`](https://github.com/llvm/llvm-project/blob/main/llvm/docs/BuildingADistribution.rst) should fix it(afaict nixpkgs doesn't have either: [`LLVM_BUILD_LLVM_DYLIB`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+LLVM_BUILD_LLVM_DYLIB&type=code), [`LLVM_DYLIB_COMPONENTS`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+LLVM_DYLIB_COMPONENTS&type=code))

I'll try to confirm this in an upstream build later.
