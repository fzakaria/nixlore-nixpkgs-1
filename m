From: "0poss" <0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc 1.73.0 (cross-compilation)
Date: Thu, 14 Dec 2023 14:58:02 +0000
Message-ID: <271736.c1856004818@nixpkgs.nixlore.dev>
In-Reply-To: <271736@nixpkgs.nixlore.dev>
References: <271736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271736#issuecomment-1856004818
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this, I was able to reproduce the bug on `aarch64-multiplatform` and `riscv64` (I haven't tested other architectures) on ab3ea20adfe05a2328b4991612912ef7db67af83 and 033b01ae61e269c1ebe768974ae5acc7959f794d :

```bash
> nix build github:NixOS/nixpkgs/033b01ae61e269c1ebe768974ae5acc7959f794d#legacyPackages.x86_64-linux.pkgsCross.riscv64.rustc                                                                                               Documents/nixpkgs
error: builder for '/nix/store/iln6qs99xg6g0h4symm67p70gs6b23c2-rustc-riscv64-unknown-linux-gnu-1.74.0.drv' failed with exit code 2;
       last 10 log lines:
       > Building stage0 library artifacts (x86_64-unknown-linux-gnu)
       > error: failed to run `rustc` to learn about target-specific information
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.74.0-src/build/bootstrap/debug/rustc - --crate-name ___ --print=file-names -Ccodegen-units=10 -Csymbol-mangling-version=legacy -Zunstable-options -Zunstable-options '--check-cfg=values(bootstrap)' '--check-cfg=values(stdarch_intel_sde)' '--check-cfg=values(no_fp_fmt_parse)' '--check-cfg=values(no_global_oom_handling)' '--check-cfg=values(no_rc)' '--check-cfg=values(no_sync)' '--check-cfg=values(freebsd12)' '--check-cfg=values(freebsd13)' '--check-cfg=values(backtrace_in_libstd)' '--check-cfg=values(target_vendor,"unikraft")' '--check-cfg=values(target_env,"libnx")' '--check-cfg=values(target_os,"teeos","hurd")' '--check-cfg=values(target_arch,"asmjs","spirv","nvptx","xtensa","mips32r6","mips64r6","csky")' -Zmacro-backtrace -Clink-args=-Wl,-z,origin '-Clink-args=-Wl,-rpath,$ORIGIN/../lib' -Csplit-debuginfo=off -Ctarget-feature=-crt-static -Cprefer-dynamic -Zinline-mir '-Zcrate-attr=doc(html_root_url="https://doc.rust-lang.org/1.74.0/")' --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=split-debuginfo --print=crate-name --print=cfg` (exit status: 1)
       >   --- stderr
       >   error: Option 'sysroot' given more than once
       >
       > Build completed unsuccessfully in 0:00:38
       > make: *** [Makefile:19: all] Error 1
       For full logs, run 'nix log /nix/store/iln6qs99xg6g0h4symm67p70gs6b23c2-rustc-riscv64-unknown-linux-gnu-1.74.0.drv'.
error: 1 dependencies of derivation '/nix/store/1jgx7wc0i9hbdpywgg2sgqhmwbip11ci-rustc-wrapper-1.74.0.drv' failed to build
```

@2xsaiko could you maybe give some details on how you managed to fix the issue on your end ? Thanks.
