From: "chadac" <chadac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Mon, 14 Apr 2025 00:41:07 +0000
Message-ID: <398156.c2800221988@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2800221988
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasonjckn I tried looking into it, honestly the issue there eludes me a bit. I found a bug in my own script that wasn't properly patching the `dylib` but just pushed up a fix to resolve it. I looked into it a bit and it looked almost like the sample program they're building with libgccjit to test that it links properly is breaking?

I did scan all `dyld` packages in `nixpkgs` to see which were impacted, here are those with duplicates (root is the package, `*` is the violating file, and `-` is the duplicate LC_RPATH instruction):
```
farstream.out
 * /nix/store/n34yychyq9hld3b2gnhqkdkf7sjxzzq6-farstream-0.2.9/lib/libfarstream-0.2.5.dylib
  - /nix/store/b9g95m3gk5p1h268i4rgajyr1x1dw3l2-gstreamer-1.24.10/lib
haskellPackages.gi-gstaudio.out
 * /nix/store/jl939glgrxi3n6mjdxqg5zj5gsbsbzc1-gi-gstaudio-1.0.28/lib/ghc-9.6.6/lib/aarch64-osx-ghc-9.6.6/libHSgi-gstaudio-1.0.28-DfJ0pgpSj97Iv6in3oP1e-ghc9.6.6.dylib
  - /nix/store/b9g95m3gk5p1h268i4rgajyr1x1dw3l2-gstreamer-1.24.10/lib
haskellPackages.gi-gstbase.out
 * /nix/store/ywcsy6j1fls004a7wh3h4rg2a99fsp2g-gi-gstbase-1.0.29/lib/ghc-9.6.6/lib/aarch64-osx-ghc-9.6.6/libHSgi-gstbase-1.0.29-BtOPS5O1K0iAdA42muXklt-ghc9.6.6.dylib
  - /nix/store/b9g95m3gk5p1h268i4rgajyr1x1dw3l2-gstreamer-1.24.10/lib
haskellPackages.gi-gstvideo.out
 * /nix/store/jcjsr0sb3pk1y4d155r7j4gz8cvmnx11-gi-gstvideo-1.0.29/lib/ghc-9.6.6/lib/aarch64-osx-ghc-9.6.6/libHSgi-gstvideo-1.0.29-HeDrivCFeByFdG4hpRkULK-ghc9.6.6.dylib
  - /nix/store/b9g95m3gk5p1h268i4rgajyr1x1dw3l2-gstreamer-1.24.10/lib
libgccjit.out
 * /nix/store/lzxyfrbxm4vjxya4fxvibnw3pj4fqsfn-libgccjit-14-20241116/lib/libgccjit.0.dylib
  - /nix/store/j2slpwgyy4w7zjjfyhhpsc7fkg1s19z3-libSystem-B/lib
  - @loader_path
neuron-mpi.out
  - /nix/store/xfh6fy6pzmriw96yqcivxmi3d666nqci-ncurses-6.5/lib
neuron.out
 * /nix/store/jv2x6mcka6agkjka25qhzjl19f1rj837-neuron-8.2.6/share/nrn/demo/release/arm64/libnrnmech.dylib
  - /nix/store/xfh6fy6pzmriw96yqcivxmi3d666nqci-ncurses-6.5/lib
pidgin.out
 * /nix/store/8yzrm8fj8ypb09rfwizrqvwj2nmxshl4-pidgin-2.14.14/lib/libpurple.0.dylib
  - /nix/store/b9g95m3gk5p1h268i4rgajyr1x1dw3l2-gstreamer-1.24.10/lib
scilab-bin.out
 * /nix/store/i7xmgvymd0q91m7z1rwi2lgiijlz7zsg-scilab-bin-6.1.1/Applications/scilab.app/Contents/lib/thirdparty/libopenblas.0.dylib
  - @loader_path
  - /opt/homebrew/Cellar/gcc/11.1.0/lib/gcc/11/gcc/aarch64-apple-darwin20/11.1.0/../../..
  - /opt/homebrew/Cellar/gcc/11.1.0/lib/gcc/11/gcc/aarch64-apple-darwin20/11.1.0
tclPackages.tcltls.out
 * /nix/store/c48lxgigzf5qqlyx46ixpw948rzs16jq-tcltls-1.7.22/lib/tcltls1.7.22/tcltls.dylib
  - /nix/store/igpisf54zhmkmqdjb6yw36yyqrj30jjq-openssl-3.4.1-dev/lib
```
