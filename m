From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Wed, 09 Jul 2025 10:53:16 +0000
Message-ID: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For open-policy-agent 1.6.0, build fails on darwin with the following error.

build failed on aarch64-darwin
```bash
error: builder for '/nix/store/12g44ihqc2bc2zzfsj49gxbm57ihx7sh-open-policy-agent-1.6.0.drv' failed with exit code 1;
       last 25 log lines:
       > ok     github.com/open-policy-agent/opa/v1/plugins     8.518s
       > ok      github.com/open-policy-agent/opa/v1/plugins/bundle      3.710s
       > ok      github.com/open-policy-agent/opa/v1/plugins/discovery   0.574s
       > ok      github.com/open-policy-agent/opa/v1/plugins/logs        0.705s
       > ?       github.com/open-policy-agent/opa/v1/plugins/logs/status [no test files]
       > ok     github.com/open-policy-agent/opa/v1/plugins/rest        3.573s
       > ok      github.com/open-policy-agent/opa/v1/plugins/server/decoding     0.285s
       > ok      github.com/open-policy-agent/opa/v1/plugins/server/encoding     0.284s
       > ok      github.com/open-policy-agent/opa/v1/plugins/server/metrics      0.288s
       > ok      github.com/open-policy-agent/opa/v1/plugins/status      1.726s
       > ok      github.com/open-policy-agent/opa/v1/profiler    0.629s
       > ok      github.com/open-policy-agent/opa/v1/refactor    0.398s
       > ok      github.com/open-policy-agent/opa/v1/rego        1.726s
       > ok      github.com/open-policy-agent/opa/v1/repl        0.548s
       > ?       github.com/open-policy-agent/opa/v1/resolver    [no test files]
       > ok     github.com/open-policy-agent/opa/v1/runtime     11.496s
       > ok     github.com/open-policy-agent/opa/v1/schemas     0.265s
       > ok      github.com/open-policy-agent/opa/v1/sdk 0.886s
       > ?       github.com/open-policy-agent/opa/v1/sdk/test    [no test files]
       > # github.com/open-policy-agent/opa/v1/server [github.com/open-policy-agent/opa/v1/server.test]
       > v1/server/server_bench_test.go:26:10: undefined: newReqV1
       > v1/server/server_bench_test.go:35:50: undefined: fixture
       > v1/server/server_bench_test.go:68:10: undefined: fixture
       > FAIL    github.com/open-policy-agent/opa/v1/server [build failed]
       > FAIL
       For full logs, run 'nix-store -l /nix/store/12g44ihqc2bc2zzfsj49gxbm57ihx7sh-open-policy-agent-1.6.0.drv'.
```
This is because the current package.nix removes a test file only on darwin environment.

https://github.com/NixOS/nixpkgs/blob/bd64cb6cbff9cbd1b1df3417cb74ac9438c1af89/pkgs/by-name/op/open-policy-agent/package.nix#L77

On OPA 1.6.0, server_bench_test.go (that depends on server_test.go) was newly added to the assets.
https://github.com/open-policy-agent/opa/blob/f8d5b50a1082e0ea8f098eef107b595ce5e15a44/v1/server/server_bench_test.go

In this PR, to fix the build, I added `rm v1/server/server_bench_test.go` to package.nix.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423747
base-commit: 85e40bd9734b67e9c649f0749dcad99fd63469ba
