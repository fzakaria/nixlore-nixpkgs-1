From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pngpaste: package builds but does not provide the executable in the correct place
Date: Wed, 11 Jun 2025 23:56:26 +0000
Message-ID: <415995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415995
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Instead of creating `bin/pngpaste`, the package creates an executable named `bin` in the root dir:

```
$ nix build nixpkgs#pngpaste
$ ls -a result/
./  ../  bin*
$ result/bin -v
pngpaste 0.2.3
```

When I try to build `home-manager` with the `pngpaste` package I get the (obvious in retrospect) error:

```
error: 1 dependencies of derivation '/nix/store/wxf6zanwz6gd312x6lf5hps4wxjqpaky-home-manager-generation.drv' failed to build
┏━ 1 Errors:
 ⋮
┃        last 1 log lines:
┃        > error: not a directory: `/nix/store/h8zyr5k8aja324rdxpds18q2ga7pn3qp-pngpaste-0.2.3/bin'
```


### Steps to reproduce

See above.

### Expected behaviour

The binary should be `bin/pngpaste`.

### Screenshots

_No response_

### Additional context

The package worked fine on the `unstable` branch from a couple of days ago.

~~https://github.com/NixOS/nixpkgs/commit/c6729488de632cc9f8af5aa82edd7097ea506c36 seems like a likely culprit.~~

https://github.com/NixOS/nixpkgs/commit/34a118f784b8e408046ff2369aeddfcc083f2b53 seems like a likely culprit.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xrr233zsz756b4srmma8z6y0ff606qd4-source`



### Notify maintainers

@samw
@wlcx @guylamar2006 since https://github.com/NixOS/nixpkgs/commit/34a118f784b8e408046ff2369aeddfcc083f2b53 seems like a very likely culprit.

(Also, is `samw` a correct nick for the maintainer? Should `maintainers` be updated?)

~~@liberodark since c6729488de632cc9f8af5aa82edd7097ea506c36 seems like a likely culprit.~~ (sorry, my mistake)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415995
