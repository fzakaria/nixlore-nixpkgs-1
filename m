From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Mon, 18 Nov 2024 17:25:24 +0000
Message-ID: <281527.c2483667373@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2483667373
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping after the recent darwin refactor (which fixed some rust infinite recursion issues with cross compilation) that this would work on unstable, I'm not having any luck on aarch64-darwin. Anyone else compiling `no_std` rust for the esp32c3 on aarch64-darwin? Would love to see your workarounds.

```
cargoBuildFlags = [
    "--config target.riscv32imc-unknown-none-elf.linker='${pkgsCross.pkgsBuildHost.llvmPackages.bintools}/bin/${pkgsCross.stdenv.cc.targetPrefix}ld.lld'"
];
```
^^^ gives me vvv
```
 error: linking with `/nix/store/q3w1hdw3qgp2w64argvjlprlb5q5hzwx-aarch64-apple-darwin-llvm-binutils-wrapper-16.0.6/bin/aarch64-apple-darwin-ld.lld` failed: exit status: 1
...
= note: aarch64-apple-darwin-ld.lld: error: unknown argument '-z'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '-z'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '--as-needed'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '-Bstatic', did you mean '-static'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '-Bdynamic', did you mean '-dynamic'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '-z'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '--gc-sections'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '-Tlinkall.x'
       >           aarch64-apple-darwin-ld.lld: error: unknown argument '-Trom_functions.x'
```

```
CARGO_TARGET_RISCV32IMC_UNKNOWN_NONE_ELF_LINKER = "lld";
nativeBuildInputs = [
    pkgsCross.llvmPackages.bintools
];
```
^^^ gives me a libffi build error vvv
```
error: builder for '/nix/store/pvzc5zjkz05s8f45j2f07n7i3icvl0pf-libffi-aarch64-apple-darwin-3.4.6.drv' failed with exit code 2;
       last 25 log lines:
       > FAIL: libffi.call/va_2.c -W -Wall -O2 (test for excess errors)
       > FAIL: libffi.call/va_3.c -W -Wall -O0 (test for excess errors)
       > FAIL: libffi.call/va_3.c -W -Wall -O2 (test for excess errors)
       > FAIL: libffi.call/va_struct1.c -W -Wall -O0 (test for excess errors)
       > FAIL: libffi.call/va_struct1.c -W -Wall -O2 (test for excess errors)
       > FAIL: libffi.call/va_struct2.c -W -Wall -O0 (test for excess errors)
       > FAIL: libffi.call/va_struct2.c -W -Wall -O2 (test for excess errors)
       > FAIL: libffi.call/va_struct3.c -W -Wall -O0 (test for excess errors)
       > FAIL: libffi.call/va_struct3.c -W -Wall -O2 (test for excess errors)
       > Running ../../testsuite/libffi.closures/closure.exp ...
       > Running ../../testsuite/libffi.complex/complex.exp ...
       > Running ../../testsuite/libffi.go/go.exp ...
       >
       >          === libffi Summary ===
       >
       > # of expected passes           316
       > # of unexpected failures   298
       > # of unsupported tests             209
       > make[3]: *** [Makefile:419: check-DEJAGNU] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-libffi-aarch64-apple-darwin-3.4.6.drv-0/libffi-3.4.6/aarch64-apple-darwin/testsuite'
       > make[2]: *** [Makefile:495: check-am] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-libffi-aarch64-apple-darwin-3.4.6.drv-0/libffi-3.4.6/aarch64-apple-darwin/testsuite'
       > make[1]: *** [Makefile:1414: check-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-libffi-aarch64-apple-darwin-3.4.6.drv-0/libffi-3.4.6/aarch64-apple-darwin'
       > make: *** [Makefile:3161: check] Error 2
       For full logs, run 'nix log /nix/store/pvzc5zjkz05s8f45j2f07n7i3icvl0pf-libffi-aarch64-apple-darwin-3.4.6.drv'.
```
