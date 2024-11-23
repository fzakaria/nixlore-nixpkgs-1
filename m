From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Sat, 23 Nov 2024 22:46:38 +0000
Message-ID: <357687.rc1855282876@nixpkgs.nixlore.dev>
In-Reply-To: <357687.rc1853628572@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.rc1853628572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1855282876
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
> +{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? haskellPackages.pandoc-cli }:

> But it is the cleaner abstraction, imo. The package wouldn't need to know about the overriding at all.
> 
> I am fine either way but I'd love to see a benchmark before throwing the idea away.

I'm happy with whatever route we take here and don't want to derail a decision, but for future reference I'm curious about the comment @maralorn made on benchmarks. Would time spent running `nix eval` or `nix build` (with caching) be enough here? If not would you have a recommendation for how you'd go about doing this?

For example, I can run something like the following but I'm not sure how to evaluate if the results here are meaningless.

```bash
# Three warmups before running each command 30 times.
> hyperfine --warmup 3 --min-runs 30 \
    "git checkout quarto-pandoc && nix build .#pandoc_3_5" \
    "git checkout quarto-pandoc-2 && nix build .#pandoc_3_5"

# Current PR.
Benchmark 1: git checkout quarto-pandoc && nix build .#pandoc_3_5
  Time (mean ± σ):      1.107 s ±  0.023 s    [User: 0.567 s, System: 0.593 s]
  Range (min … max):    1.074 s …  1.150 s    30 runs
 
# Override haskellPackages
Benchmark 2: git checkout quarto-pandoc-2 && nix build .#pandoc_3_5
  Time (mean ± σ):      1.134 s ±  0.012 s    [User: 0.582 s, System: 0.601 s]
  Range (min … max):    1.115 s …  1.158 s    30 runs
 
Summary
  git checkout quarto-pandoc && nix build .#pandoc_3_5 ran
    1.02 ± 0.02 times faster than git checkout quarto-pandoc-2 && nix build .#pandoc_3_5
```
