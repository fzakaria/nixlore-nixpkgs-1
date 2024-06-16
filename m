From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.busybox
Date: Sun, 16 Jun 2024 14:13:06 +0000
Message-ID: <314111.c2171681932@nixpkgs.nixlore.dev>
In-Reply-To: <314111@nixpkgs.nixlore.dev>
References: <314111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314111#issuecomment-2171681932
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks the same as https://github.com/NixOS/nixpkgs/issues/317526 which is due to https://github.com/llvm/llvm-project/issues/94958 (search path prefers .so files with `-r`). i agree that passing in libunwind unconditionally seems not good.

if one builds libcxx with `LLVM_ENABLE_RUNTIMES=libcxx;libcxxabi;libunwind` the linker script at `libc++.so` will result in `INPUT(libc++.so.1 -lc++abi -lunwind)` but we don't so we add `-lunwind` unconditionally. it is not clear to me why c code needs libunwind.
