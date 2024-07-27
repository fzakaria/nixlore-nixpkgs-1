From: "nyadiia" <nyadiia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fuzzy-logic-toolkit
Date: Sat, 27 Jul 2024 21:46:38 +0000
Message-ID: <330517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330517
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build using octaveFull.withPackages or octave.withPackages
```nix
pkgs.octaveFull.withPackages ( opkgs: [ opkgs.fuzzy-logic-toolkit ] )
pkgs.octave.withPackages ( opkgs: [ opkgs.fuzzy-logic-toolkit ] )
```
### Build log
```
error: parse error near line 49 of file /nix/store/pqjy1zv9f66a5rv4s2qlnlfllm04brzn-octave-9.2.0-env/share/octave/octave_packages/fuzzy-logic-toolkit-0.4.6/algebraic_sum.m

  syntax error

>>>     retval = x .+ y .- x .* y;
                    ^
error: called from
    doc_cache_create>create_cache at line 116 column 20
    gen_doc_cache_in_dir>@<anonymous> at line 150 column 20
    doc_cache_create>gen_doc_cache_in_dir at line 151 column 9
    doc_cache_create at line 62 column 12
    install>generate_lookfor_cache at line 836 column 5
    install at line 241 column 7
    pkg at line 619 column 9
error: ignoring const execution_exception& while preparing to exit
```
Full log: https://gist.github.com/nyadiia/38929db3ce51076e7d8470933d8f9a08

### Additional context

This build failure only occurs when building using withPackages, building octavePackages.fuzzy-logic-toolkit works fine.

### Notify maintainers
@KarlJoad
@afh

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330517
