From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: clang-cl does not respect `/winsdkdir`
Date: Tue, 10 Dec 2024 09:50:11 +0000
Message-ID: <363719.c2531044635@nixpkgs.nixlore.dev>
In-Reply-To: <363719@nixpkgs.nixlore.dev>
References: <363719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363719#issuecomment-2531044635
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy  there’s no `clang-cl` in the wrapped clang package, so I couldn’t.

I tried adding a wrapper [here](https://github.com/NixOS/nixpkgs/blob/b9cbab7e1bca23161e6da701a8eb6294230a4f05/pkgs/build-support/cc-wrapper/default.nix#L418):

```nix
    + optionalString isClang ''
      wrap clang-cl $wrapper $ccPath/clang-cl
    ''
```

but that results in:

```shell
$ NIX_DEBUG=1 clang-cl /winsdkdir .xwin-cache/splat/sdk /vctoolsdir .xwin-cache/splat/crt /c test.c -v
HARDENING: disabled flags: pacret pie pic stackclashprotection fortify3 shadowstack format zerocallusedregs stackprotector fortify strictoverflow trivialautovarinit
extra flags before to /nix/store/im1yhwr0p1j7r5mi47cyn4sq3wmhzkzf-clang-18.1.8/bin/clang-cl:
  -Wl\,-dynamic-linker=/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/ld-linux-x86-64.so.2
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/im1yhwr0p1j7r5mi47cyn4sq3wmhzkzf-clang-18.1.8/bin/clang-cl:
  /winsdkdir
  .xwin-cache/splat/sdk
  /vctoolsdir
  .xwin-cache/splat/crt
  /c
  test.c
  -v
extra flags after to /nix/store/im1yhwr0p1j7r5mi47cyn4sq3wmhzkzf-clang-18.1.8/bin/clang-cl:
  -B/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/
  -idirafter
  /nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include
  -B/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0
  --gcc-toolchain=/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0
  -B/nix/store/2j35g928qczhj13kfi7yxm09wg2jiv14-clang-18.1.8-lib/lib
  -resource-dir=/nix/store/g4ls7lz5wrwq2llx5a6gabhpqdv7ndi1-clang-wrapper-18.1.8/resource-root
  -B/nix/store/yf25jkzfc4cl2hf02cv0vz93yd5z2xq0-binutils-wrapper-2.43.1/bin/
  -L/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib
  -L/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0
  -L/nix/store/ybjcla5bhj8g1y84998pn4a2drfxybkv-gcc-13.3.0-lib/lib
  -L/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0//lib
  -L/nix/store/j8rzqx7farv0w3isp9z943zy437zk02f-gcc-13.3.0-libgcc/lib
  -L/nix/store/2j35g928qczhj13kfi7yxm09wg2jiv14-clang-18.1.8-lib/lib
clang-cl: error: argument to '-target' is missing (expected 1 value)
clang-cl: error: no input files
```

(adding a `-target` flag doesn’t meaningfully change the result).

I suspect the `clang-cl` command requires some special handling or a wrapper of its own?
