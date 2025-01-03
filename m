From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Fri, 03 Jan 2025 01:05:30 +0000
Message-ID: <368672.c2568575750@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2568575750
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the proper solution is that the ROCm LLVM should never itself be an `stdenv`, hence we don't even need to build `libc`, `libcxx`, `libunwind`, etc. The ROCm LLVM should be used solely for compiling HIP and therefore doesn't need all of those LLVM runtimes except `compiler-rt`. It can get the rest from `stdenv`.

We should just build a monolithic derivation of ROCm LLVM containing `llvm`, `clang`, `lld`, and `compiler-rt` (with a `wrapCC` to allow it to find libgcc/libc/libstdc++). When we need it to compile HIP code, just set `CMAKE_CXX_COMPILER` to `hipcc` or the wrapped clang. An additional advantage of this approach is that this separates the HIP compiler from the C/C++ compiler; namely, just because parts of the codebase uses HIP doesn't mean the entire thing needs to be compiled using the HIP compiler, which currently isn't the case. This may be particular helpful for packages like `llama-cpp`, where we can freely choose the C/C++ compiler that would bring the best performance for CPU inference while enabling HIP support.

See #370435 for an example of how this would work. The core changes (which I would consider simplifications) are in `pkgs/development/rocm-modules/6/llvm/default.nix`. Most derivations would not need changes except updating the `broken` field to query the HIP compiler version from ROCm LLVM instead of `stdenv.cc`.
