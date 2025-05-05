From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2: add zstd
Date: Mon, 05 May 2025 04:19:09 +0000
Message-ID: <403646.c2849871322@nixpkgs.nixlore.dev>
In-Reply-To: <403646@nixpkgs.nixlore.dev>
References: <403646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403646#issuecomment-2849871322
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the rpy2 source code, you're right in that the issue arises at that line, but I'm not sure this is the solution. Currently, R does not provide any hardcoded paths to any of the libraries used when compiling R:
```
; R CMD config --ldflags
-Wl,--export-dynamic -fopenmp  -L/nix/store/f6rlxd0cai3ldz3s25h12v6xyk0rjcld-R-4.5.0/lib/R/lib -lR -L/nix/store/gd0nqxbn5nz4as2pbkkr0xb753j4b2b9-pcre2-10.44/lib -lpcre2-8 -ldeflate -lzstd
-llzma -lbz2 -lz -lrt -ldl -lm -licuuc -licui18n
```
As you can see, the only directly provided paths are to R itself and (for some reason) PCRE. Nonetheless, rpy2 manages to link against everything except zstd. I can't quite understand why rpy2 doesn't pick up zstd if part of the `buildInputs` (of rpy2) but it is an issue to be resolved.

Adopting the solution here resolves the path issue for zstd specifically, and leaves us with a mixed solution with most libraries not containg the nix store path. This is less preferable than either providing all search paths or no search paths, as this mixed middle ground inherits the disadvantages of both approaches.

The minimal fix would seem to be addressing the rpy2 search issue rather than patching upstream in R.
