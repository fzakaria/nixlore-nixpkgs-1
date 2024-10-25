From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release 24.05] vencord: 1.10.2 -> 1.10.5
Date: Fri, 25 Oct 2024 23:24:44 +0000
Message-ID: <351216.c2439036881@nixpkgs.nixlore.dev>
In-Reply-To: <351216@nixpkgs.nixlore.dev>
References: <351216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351216#issuecomment-2439036881
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm little bit confused. In 9744efc3b0b81a8a71855869136d40820878662b vencord's `pnpmDeps.hash` got changed
```diff
- hash = "sha256-bosCE9gBFCcM3Ww6sJmhps/cl4lovXKMieYpkqAMst8=";
+ hash = "sha256-YBWe4MEmFu8cksOIxuTK0deO7q0QuqgOUc9WkUNBwp0=";
```
The new hash builds fine on `master` *(`nix build github:nixos/nixpkgs/71fc5743a87cbbc0effb44764761205bed7bc5c7#vencord`)*, but it fails here on `release-24.05`? That's also why the first `nixpkgs-review` failed

What am I missing here?

Also the CODEOWNERS check fails, but it seems like it's totally unrelated to this PR:

Log
```console
==> Executing Duplicated Pattern Checker (116.167µs)
    Check OK
==> Executing Valid Syntax Checker (822.484µs)
    Check OK
==> Executing File Exist Checker (6.510747ms)
    [err] line 370: "pkgs/os-specific/linux/lxc/" does not match any files in repository
==> Executing [Experimental] Avoid Shadowing Checker (8.178609ms)
    Check OK
==> Executing Valid Owner Checker (5.924511002s)
    Check OK

5 check(s) executed, 1 failure(s)
Error: Process completed with exit code 3.
```
