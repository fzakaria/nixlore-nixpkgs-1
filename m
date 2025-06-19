From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: switch to unity build for 70% compilation speed improvement
Date: Thu, 19 Jun 2025 18:22:36 +0000
Message-ID: <405385.c2988852953@nixpkgs.nixlore.dev>
In-Reply-To: <405385@nixpkgs.nixlore.dev>
References: <405385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405385#issuecomment-2988852953
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unity builds in contrast to #405384 reduce build times much more significantly for me.

From ~73s to ~42s, almost halving the build time. This is without the ninja change, which seems to compound nicely (as your research seems to show).

```shell
# without patch
❯ nx hyperfine 'nix build .#mumble --rebuild' --warmup 1 --ignore-failure
Benchmark 1: nix build .#mumble --rebuild
  Time (mean ± σ):     73.287 s ±  2.462 s    [User: 0.679 s, System: 3.338 s]
  Range (min … max):   69.478 s … 77.686 s    10 runs
 
  Warning: Ignoring non-zero exit code.

# with patch
❯ nx hyperfine 'nix build .#mumble --rebuild' --warmup 1 --ignore-failure
Benchmark 1: nix build .#mumble --rebuild
  Time (mean ± σ):     42.713 s ±  1.435 s    [User: 0.089 s, System: 1.216 s]
  Range (min … max):   39.891 s … 44.800 s    10 runs
 
  Warning: Ignoring non-zero exit code.
```
