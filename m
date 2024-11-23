From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Sat, 23 Nov 2024 17:23:50 +0000
Message-ID: <358328.c2495548058@nixpkgs.nixlore.dev>
In-Reply-To: <358328@nixpkgs.nixlore.dev>
References: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328#issuecomment-2495548058
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing the same behaviour on aarch64-darwin as well.

```
      > clang-16: warning: argument unused during compilation: '-isystem /nix/store/14nh7h7pjj1zp1rc8i69b7fv0yrvxswk-libsbuf-14.1.0-dev/include' [-Wunused-command-line-argument]
       > clang-16: warning: argument unused during compilation: '-isystem /nix/store/8pnlfb84k70ydv2nx8zacr4xdsy22ff9-cups-headers-2.4.11/include' [-Wunused-command-line-argument]
       > ld: warning: directory not found for option '-F/nix/store/w130bnpp2y71jiphjnqn2nz5shwm69d7-CoreFoundation-11.0/Library/Frameworks'
       > ld: library not found for -lc
       > An error occurred while linking
       > pp.pas(252,36) Error: Error while linking
       > pp.pas(252,36) Fatal: There were 1 errors compiling module, stopping
       > Fatal: Compilation aborted
       > Error: /nix/store/x3a1awq1g0bfzlm6mdm0ycd0dfwacfnp-fpc-binary-3.2.2/bin/ppca64 returned an error exitcode
       > make[6]: *** [Makefile:4283: ppca64] Error 1
       > make[6]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
       > make[5]: *** [Makefile:4331: next] Error 2
       > make[5]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
       > make[4]: *** [Makefile:4335: ppc1] Error 2
       > make[4]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
       > make[3]: *** [Makefile:4347: cycle] Error 2
       > make[3]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
       > make[2]: *** [Makefile:2800: compiler_cycle] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc'
       > make[1]: *** [Makefile:2832: build-stamp.aarch64-darwin] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc'
       > make: *** [Makefile:2306: fpcsrc/build-stamp.aarch64-darwin] Error 2
       For full logs, run 'nix log /nix/store/5z15w3qfz53i6isb3xw82nrpapp6022x-fpc-3.2.2.drv'.
nix build "github:nixos/nixpkgs/master#fpc" --print-out-paths  2.37s user 3.33s system 10% cpu 56.623 total
```
