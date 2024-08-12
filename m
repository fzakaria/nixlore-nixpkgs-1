From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Mon, 12 Aug 2024 11:16:04 +0000
Message-ID: <331795.c2283692669@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2283692669
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve confirmed that `ffmpeg_{4,6,7}-full` all build successfully on `aarch64-darwin` after this change.

The build is consistently ~3 s faster with NInja:

```
[emily@aarch64:~/nixpkgs]$ hyperfine --warmup 4 \
  "nix build --impure --rebuild --no-link --expr 'with import ./. {}; callPackage ./pkgs/development/libraries/chromaprint { }'" \
  "nix build --impure --rebuild --no-link --expr 'with import ./. {}; callPackage ./pkgs/development/libraries/chromaprint { ninja = null; }'"
Benchmark 1: nix build --impure --rebuild --no-link --expr 'with import ./. {}; callPackage ./pkgs/development/libraries/chromaprint { }'
  Time (mean ± σ):     16.173 s ±  0.542 s    [User: 1.253 s, System: 0.436 s]
  Range (min … max):   15.558 s … 17.147 s    10 runs
 
Benchmark 2: nix build --impure --rebuild --no-link --expr 'with import ./. {}; callPackage ./pkgs/development/libraries/chromaprint { ninja = null; }'
  Time (mean ± σ):     19.512 s ±  0.655 s    [User: 1.300 s, System: 0.441 s]
  Range (min … max):   18.865 s … 20.593 s    10 runs
 
Summary
  nix build --impure --rebuild --no-link --expr 'with import ./. {}; callPackage ./pkgs/development/libraries/chromaprint { }' ran
    1.21 ± 0.06 times faster than nix build --impure --rebuild --no-link --expr 'with import ./. {}; callPackage ./pkgs/development/libraries/chromaprint { ninja = null; }'
```

I can remove it if you really don’t like it, but I think it’s a clear improvement to use a more tightly‐scoped, faster build tool that has better semantics. The CMake developers themselves have even [considered changing the default](https://gitlab.kitware.com/cmake/cmake/-/issues/23449).
