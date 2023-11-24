From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation from x86_64 to x86_64 with custom gcc arch/tune fails
Date: Fri, 24 Nov 2023 01:16:15 +0000
Message-ID: <268767.c1825039504@nixpkgs.nixlore.dev>
In-Reply-To: <268767@nixpkgs.nixlore.dev>
References: <268767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268767#issuecomment-1825039504
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin stdenv adapters stuff seems to be broken. Doing it this way in latest nixos-unstable (global overlay):
>
> ```
> self: super: {
>     stdenv = super.withCFlags [ "-O3" "-march=znver2" "-mtune=znver2" "-flto" ] super.stdenv;
> }
> ```
>
> always results in error
>
> ```
> error: The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: NIX_CFLAGS_COMPILE`
> ```
This is because something is setting `NIX_CFLAGS_COMPILE` instead of `env.NIX_CFLAGS_COMPILE`, it would probably be possible to choose which one to use with some conditionals, but I'm not inclined to do it because people should switch to using the `env` attrset for environmental variables within builds to support `structuredAttrs`.

Found a issue https://github.com/NixOS/nixpkgs/issues/269539

Answer before realizing the error was about overlapping attrs
Works fine here
```
nix build --expr '(import ./. { overlays = [(self: super: {stdenv = super.withCFlags [ "-O3" "-march=znver2" "-mtune=znver2" "-flto" ] super.stdenv;  })]; }).zsh' --impure --keep-failed
```
because `toString` is run on it https://github.com/NixOS/nixpkgs/blob/3ccf65f738553bf3d3ee7ebeb2e885c2d9653007/pkgs/stdenv/adapters.nix#L290

however it fails with stuff like
```
expand-response-params> cc1: error: bad value ('znver2') for '-march=' switch
expand-response-params> cc1: note: valid arguments to '-march=' switch are: nocona core2 nehalem corei7 westmere sandybridge corei7-avx ivybridge core-avx-i haswell core-avx2 broadwell skylake skylake-avx512 cannonlake icelake-client icelake-server bonnell atom silvermont slm knl knm x86-64 eden-x2 nano nano-1000 nano-2000 nano-3000 nano-x2 eden-x4 nano-x4 k8 k8-sse3 opteron opteron-sse3 athlon64 athlon64-sse3 athlon-fx amdfam10 barcelona bdver1 bdver2 bdver3 bdver4 znver1 btver1 btver2 native; did you mean 'znver1'?
```
(likely related https://github.com/NixOS/nixpkgs/issues/253713)

To avoid the bootstrapping stuff do ` import ./. { config = { replaceStdenv = ({ pkgs }: pkgs.withCFlags [ "-O3" "-march=znver2" "-mtune=znver2" "-flto" ] pkgs.stdenv); }; };`

This still fails with errors like
```
> g++ -g -O2  -o gperf version.o positions.o options.o keyword.o keyword-list.o input.o bool-array.o hash-table.o search.o output.o main.o ../lib/libgp.a -lm
> /nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: /build/ccPAfibH.ltrans0.ltrans.o: in function `Input::read_input()':
> /build/gperf-3.1/src/./input.cc:254: undefined reference to `get_delim(char**, unsigned long*, int, _IO_FILE*)'
> /nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: /build/ccPAfibH.ltrans0.ltrans.o: in function `Hash_Table::insert(KeywordExt*)':
> /build/gperf-3.1/src/./hash-table.cc:143: undefined reference to `hashpjw(unsigned char const*, unsigned int)'
```
