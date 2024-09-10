From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: don't include empty directories
Date: Tue, 10 Sep 2024 00:26:26 +0000
Message-ID: <340778.c2339379939@nixpkgs.nixlore.dev>
In-Reply-To: <340778@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778#issuecomment-2339379939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is a tricky one, because it increases evaluation time for every Nixpkgs evaluation. Not by much, but measurably:

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| Before | 149.1 ± 2.7 | 145.2 | 156.5 | 1.00 |
| After | 198.5 ± 2.5 | 193.4 | 203.8 | 1.33 ± 0.03 |

This is by running `hyperfine` on
```
nix-instantiate --eval -E 'builtins.seq (import <nixpkgs> {}) null'
```
The fix for the issue is nice, but it's a tricky call as to whether it's worth it for the evaluation time increase. I'm on the edge!

A future alternative would be to have a `builtins.readPackages ./pkgs/by-name` to never worry about performance of `pkgs/by-name` anymore.
