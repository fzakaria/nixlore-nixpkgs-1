From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Tue, 29 Jul 2025 15:40:05 +0000
Message-ID: <409265.c3133078010@nixpkgs.nixlore.dev>
In-Reply-To: <409265@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#issuecomment-3133078010
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we make the patch less linux-specific? Conceptually, we're talking about about generally building a "freestanding" compiler-rt on a non-freestanding platform, of which Linux is merely one example.

https://github.com/llvm/llvm-project/blob/0c0aa56cdcf1fe3970a5f3875db412530512fc07/compiler-rt/lib/builtins/CMakeLists.txt#L884

It looks like setting `COMPILER_RT_DISABLE_AARCH64_FMV` is a better non-linux specific way forward here.
