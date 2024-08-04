From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Sun, 04 Aug 2024 06:04:09 +0000
Message-ID: <330316.c2267358056@nixpkgs.nixlore.dev>
In-Reply-To: <330316@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#issuecomment-2267358056
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit breaks firefox and thunderbird

error: builder for '/nix/store/slax6bvi346jmqjpbh3ixizjgs4bhir5-thunderbird-unwrapped-115.13.0.drv' failed with exit code 1;
       last 10 log lines:
       >  0:09.06(B DEBUG: |   ;(B(B
       >  0:09.06(B DEBUG: |   return 0;(B(B
       >  0:09.06(B DEBUG: | }(B(B
       >  0:09.06(B DEBUG: Executing: `/nix/store/jl7pn7ahvq0kyr86pf0w2c2h9ca1pn94-wasm32-unknown-wasi-clang-wrapper-18.1.8/bin/wasm32-unknown-wasi-cc -std=gnu99 /build/conftest.4mv9xe3w.c --sysroot=/nix/store/6mqf2cb15b436zgwc84dgjpv5vbawih0-wasi-sysroot`(B(B
       >  0:09.06(B DEBUG: The command returned non-zero exit status 1.(B(B
       >  0:09.06(B DEBUG: Its error output was:(B(B
       >  0:09.06(B DEBUG: | wasm-ld: error: unknown argument: --undefined-version(B(B
       >  0:09.06(B DEBUG: | clang: error: linker command failed with exit code 1 (use -v to see invocation)(B(B
       >  0:09.06(B ERROR: Cannot find wasi libraries or problem with the wasm linker. Please fix the problem. Or build with --without-wasm-sandboxed-libraries.(B(B
       > *** Fix above errors and then restart with "./mach build"
       For full logs, run 'nix log /nix/store/slax6bvi346jmqjpbh3ixizjgs4bhir5-thunderbird-unwrapped-115.13.0.drv'.
error: 1 dependencies of derivation '/nix/store/cv3r6hwbxhrkq50f060q3c4ajqb2dmfv-thunderbird-115.13.0.drv' failed to build
note: keeping build directory '/tmp/nix-build-firefox-unwrapped-128.0.3.drv-2/build'
error: builder for '/nix/store/4asrnhz2i3whvapghmalk1cpjsn3rja1-firefox-unwrapped-128.0.3.drv' failed with exit code 1;
       last 10 log lines:
       >  0:10.50(B DEBUG: |   ;(B(B
       >  0:10.50(B DEBUG: |   return 0;(B(B
       >  0:10.50(B DEBUG: | }(B(B
       >  0:10.50(B DEBUG: Executing: `/nix/store/jl7pn7ahvq0kyr86pf0w2c2h9ca1pn94-wasm32-unknown-wasi-clang-wrapper-18.1.8/bin/wasm32-unknown-wasi-cc -std=gnu99 /build/conftest.muc6eb2g.c --sysroot=/nix/store/6mqf2cb15b436zgwc84dgjpv5vbawih0-wasi-sysroot`(B(B
       >  0:10.50(B DEBUG: The command returned non-zero exit status 1.(B(B
       >  0:10.50(B DEBUG: Its error output was:(B(B
       >  0:10.50(B DEBUG: | wasm-ld: error: unknown argument: --undefined-version(B(B
       >  0:10.50(B DEBUG: | clang: error: linker command failed with exit code 1 (use -v to see invocation)(B(B
       >  0:10.50(B ERROR: Cannot find wasi libraries or problem with the wasm linker. Please fix the problem. Or build with --without-wasm-sandboxed-libraries.(B(B
       > *** Fix above errors and then restart with "./mach build"
       For full logs, run 'nix log /nix/store/4asrnhz2i3whvapghmalk1cpjsn3rja1-firefox-unwrapped-128.0.3.drv'.
