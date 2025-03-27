From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: build go program under pkgsStatic on darwin fail
Date: Thu, 27 Mar 2025 01:53:50 +0000
Message-ID: <393583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393583
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Try to build statically linked golang binaries under darwin.

BTW, it never works before I believe, just try my luck with the latest macOS sdk refactoring.

### Steps to reproduce

The simplest way to reproduce the error is:
```
$ nix build github:NixOS/nixpkgs/nixpkgs-unstable#pkgsStatic.buildPackages.go
error: builder for '/nix/store/8apvpm1x1wr7d0s8ldsj0ankzghcwnk9-go-1.24.1.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: buildPhase
       > core file size              (blocks, -c) 0
       > data seg size               (kbytes, -d) unlimited
       > file size                   (blocks, -f) unlimited
       > max locked memory           (kbytes, -l) unlimited
       > max memory size             (kbytes, -m) unlimited
       > open files                          (-n) 1048576
       > pipe size                (512 bytes, -p) 1
       > stack size                  (kbytes, -s) 8176
       > cpu time                   (seconds, -t) unlimited
       > max user processes                  (-u) 10666
       > virtual memory              (kbytes, -v) unlimited
       > /private/tmp/nix-build-go-1.24.1.drv-0/go/src /private/tmp/nix-build-go-1.24.1.drv-0/go
       > Building Go cmd/dist using /nix/store/k3fwfwiyasnniddbq6v4790vqp1va908-go-1.22.12-darwin-arm64-bootstrap/share/go. (go1.22.12 darwin/arm64)
       > Building Go toolchain1 using /nix/store/k3fwfwiyasnniddbq6v4790vqp1va908-go-1.22.12-darwin-arm64-bootstrap/share/go.
       > Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
       > Building Go toolchain2 using go_bootstrap and Go toolchain1.
       > Building Go toolchain3 using go_bootstrap and Go toolchain2.
       > Building packages and commands for darwin/arm64.
       > # net/internal/cgotest
       > ../go/src/net/internal/cgotest/resstate.go:10:10: fatal error: 'resolv.h' file not found
       >    10 | #include <resolv.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
       > go tool dist: FAILED: /private/tmp/nix-build-go-1.24.1.drv-0/go/pkg/tool/darwin_arm64/go_bootstrap install std: exit status 1
       For full logs, run 'nix log /nix/store/8apvpm1x1wr7d0s8ldsj0ankzghcwnk9-go-1.24.1.drv'.
```
### Expected behaviour

static build go program should work on darwin

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hgl6kdkgbzm71aiwk4blzipcfm2ghyvq-source`
```
### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393583
