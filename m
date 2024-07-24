From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Wed, 24 Jul 2024 08:30:52 +0000
Message-ID: <320432.c2247219368@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2247219368
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For aarch64-darwin:
```
       > [508/511] Linking C static library lib/builtins/libclang_rt.builtins_arm64_osx.a
       > [509/511] Generating ../darwin/libclang_rt.osx.a
       > FAILED: lib/darwin/libclang_rt.osx.a /tmp/nix-build-compiler-rt-libc-aarch64-apple-darwin-16.0.6.drv-0/compiler-rt-src-16.0.6/compiler-rt/build/lib/darwin/libclang_rt.osx.a
       > cd /tmp/nix-build-compiler-rt-libc-aarch64-apple-darwin-16.0.6.drv-0/compiler-rt-src-16.0.6/compiler-rt/build/lib/builtins && /nix/store/b4lfys8gkiwwdad8nxsdfhzvy5gzi1jw-cmake-3.29.6/bin/cmake -E make_directory /tmp/nix-build-compiler-rt-libc-aarch64-apple-darwin-16.0.6.drv-0/compiler-rt-src-16.0.6/compiler-rt/build/lib/darwin && /nix/store/5pn1viwwkw60f9gcrcbcsg9792rrlpgz-llvm-binutils-16.0.6/bin/aarch64-apple-darwin-lipo -output /tmp/nix-build-compiler-rt-libc-aarch64-apple-darwin-16.0.6.drv-0/compiler-rt-src-16.0.6/compiler-rt/build/lib/darwin/libclang_rt.osx.a -create -arch arm64 /tmp/nix-build-compiler-rt-libc-aarch64-apple-darwin-16.0.6.drv-0/compiler-rt-src-16.0.6/compiler-rt/build/lib/builtins/libclang_rt.builtins_arm64_osx.a
       > /bin/sh: /nix/store/5pn1viwwkw60f9gcrcbcsg9792rrlpgz-llvm-binutils-16.0.6/bin/aarch64-apple-darwin-lipo: No such file or directory
       > [510/511] Linking C static library lib/builtins/libclang_rt.cc_kext_arm64_osx.a
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/9aczpyanlpj3d291d9zfxfajfvg0rs58-compiler-rt-libc-aarch64-apple-darwin-16.0.6.drv'.
```
