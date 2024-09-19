From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Thu, 19 Sep 2024 22:05:02 +0000
Message-ID: <324155.c2362282464@nixpkgs.nixlore.dev>
In-Reply-To: <324155@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#issuecomment-2362282464
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added tracing to your flake. It’s failing when it tries to evaluate armv7a-darwin.

Edit: This is a minimal reproducer:

```shell
$ nix eval --impure -E 'import (builtins.getFlake "github:NixOS/nixpkgs")  { system = "armv7a-darwin"; }'
error:
       … while evaluating a branch condition
         at /nix/store/7mfai28m4yqdnvhbyzd7jg57nzlwgc73-source/pkgs/stdenv/booter.nix:99:7:
           98|     thisStage =
           99|       if args.__raw or false
             |       ^
          100|       then args'

       … while evaluating 'args' to select '__raw' on it
         at /nix/store/7mfai28m4yqdnvhbyzd7jg57nzlwgc73-source/pkgs/stdenv/booter.nix:99:10:
           98|     thisStage =
           99|       if args.__raw or false
             |          ^
          100|       then args'

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: opening file '/nix/store/7mfai28m4yqdnvhbyzd7jg57nzlwgc73-source/pkgs/os-specific/darwin/apple-source-releases/xnu/headers-10.12-arm64.txt': No such file or directory
```
