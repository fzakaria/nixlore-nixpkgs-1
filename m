From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Fri, 15 Nov 2024 20:00:21 +0000
Message-ID: <354029.c2479826371@nixpkgs.nixlore.dev>
In-Reply-To: <354029@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#issuecomment-2479826371
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For fun:
```
$ hyperfine -i "nixos-rebuild list-generations" "./result/bin/nixos-rebuild-ng list-generations"
Benchmark 1: nixos-rebuild list-generations
  Time (mean ± σ):     510.0 ms ±  13.2 ms    [User: 182.7 ms, System: 361.7 ms]
  Range (min … max):   492.9 ms … 532.5 ms    10 runs

  Warning: Ignoring non-zero exit code.

Benchmark 2: ./result/bin/nixos-rebuild-ng list-generations
  Time (mean ± σ):     108.4 ms ±   5.3 ms    [User: 81.6 ms, System: 26.0 ms]
  Range (min … max):    98.5 ms … 119.0 ms    27 runs

Summary
  ./result/bin/nixos-rebuild-ng list-generations ran
    4.71 ± 0.26 times faster than nixos-rebuild list-generations
```

BTW, I either need to run `nixos-rebuild` with `sudo` or ignore the fact that it exists with error (even if it outputs the result), because it fails with `find: ‘/nix/var/nix/profiles/per-container’: Permission denied`. This is fixed in `nixos-rebuild-ng`.
