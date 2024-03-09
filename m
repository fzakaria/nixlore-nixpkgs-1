From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Sat, 09 Mar 2024 21:12:05 +0000
Message-ID: <292043.c1986981867@nixpkgs.nixlore.dev>
In-Reply-To: <292043@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#issuecomment-1986981867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My `aarch64-darwin` build failed on `/nix/store/dfw5k8iw306ck9snh2ryy360033inzpp-llvm-16.0.6.drv`
> 
> ```
> [3434/4188] Linking CXX shared module lib/LLVMPolly.so
> FAILED: lib/LLVMPolly.so
> : && /nix/store/z2j06r26xwdqvf81xw2l2la9dmknignl-bootstrap-stage-xclang-clang-wrapper-boot/bin/clang++ -stdlib=libc++ -fPIC -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -W>
> ld: file not found: @rpath/lib/libc++abi.dylib for architecture arm64

this seems to be caused by https://github.com/NixOS/nixpkgs/issues/294518. the libc++ provided in the bootstrap-tools tarball library path for lib++abi is wrong (it maps to `@loader_path/../lib/lib/libc++abi.dylib`). I was able to reproduce this on x64 darwin when using a libc++ with a similar broken paths.

added a workaround that should fix. can remove once the bootstrap-tools tarball is updated. @philiptaron could you try the build again?
