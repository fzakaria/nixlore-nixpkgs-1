From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: Fix compiling on LLVM 19
Date: Tue, 25 Feb 2025 21:19:39 +0000
Message-ID: <384435.r2642484887@nixpkgs.nixlore.dev>
In-Reply-To: <384435@nixpkgs.nixlore.dev>
References: <384435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384435#pullrequestreview-2642484887
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested

```bash
nix build --no-link --print-out-paths -L --impure --expr "let pkgs = import ./. { }; in pkgs.vigra.override { stdenv = pkgs.clangStdenv; }"
```

and

```bash
nix build --no-link --print-out-paths -L --impure --expr "let pkgs = import ./. { }; in pkgs.vigra.override { stdenv = pkgs.libcxxStdenv; }"
```

on both the `master` branch and this feature branch.

The compilation on the master branch indicates that the failure is caused by the use of `--this`  in the source, which matches the description of the upstream PR ukoethe/vigra#592.

The above compilation failures are fixed in this feature branch, which is exactly what this PR aims to achieve.

The OfBorg builds show that `vigra` fails to build on Darwin (MacOS). This is not a regression, as `vigra`'s Darwin builds already fail on `master` on Hydra.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
