From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stockfish: 17 -> 17.1 by adding updateScript
Date: Tue, 27 May 2025 09:00:59 +0000
Message-ID: <409849.c2911742556@nixpkgs.nixlore.dev>
In-Reply-To: <409849@nixpkgs.nixlore.dev>
References: <409849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409849#issuecomment-2911742556
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally use [an overlay](https://github.com/ornicar/dotfiles/blob/f7f85740eefc729be29d06fb71c0e591a5a6e718/nix/overlays/default.nix#L44) to get stockfish compiled with `avx512`. On my 9900x it's almost twice as fast as the generic x86-64 version:

```
Version                    : Stockfish 17.1
Compiled by                : g++ (GNUC) 14.2.1 on Linux
Compilation architecture   : x86-64
Compilation settings       : 64bit SSE2
Compiler __VERSION__ macro : 14.2.1 20250322
Large pages                : yes
User invocation            : speedtest
Filled invocation          : speedtest 24 3072 150
Available processors       : 0-23
Thread count               : 24
Thread binding             : none
TT size [MiB]              : 3072
Hash max, avg [per mille]  :
    single search          : 31, 16
    single game            : 501, 313
Total nodes searched       : 2642064479
Total search time [s]      : 153.557
Nodes/second               : 17205757
```

```
Version                    : Stockfish 17.1
Compiled by                : g++ (GNUC) 14.2.1 on Linux
Compilation architecture   : x86-64-avx512
Compilation settings       : 64bit AVX512 BMI2 AVX2 SSE41 SSSE3 SSE2 POPCNT
Compiler __VERSION__ macro : 14.2.1 20250322
Large pages                : yes
User invocation            : speedtest
Filled invocation          : speedtest 24 3072 150
Available processors       : 0-23
Thread count               : 24
Thread binding             : none
TT size [MiB]              : 3072
Hash max, avg [per mille]  :
    single search          : 62, 30
    single game            : 794, 578
Total nodes searched       : 4831123353
Total search time [s]      : 153.515
Nodes/second               : 31470041
```
