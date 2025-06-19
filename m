From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Switch to upstream build system: ninja
Date: Thu, 19 Jun 2025 18:05:35 +0000
Message-ID: <405384.c2988827068@nixpkgs.nixlore.dev>
In-Reply-To: <405384@nixpkgs.nixlore.dev>
References: <405384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405384#issuecomment-2988827068
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this a great excuse to try out [hyperfine](https://github.com/sharkdp/hyperfine). This is what I got:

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
  Time (mean ± σ):     60.481 s ±  2.828 s    [User: 0.089 s, System: 1.173 s]
  Range (min … max):   57.687 s … 66.910 s    10 runs
 
  Warning: Ignoring non-zero exit code.
```

I see a noticeable improvement, however it's not gigantic.
