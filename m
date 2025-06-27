From: "0xCCF4" <0xCCF4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Fri, 27 Jun 2025 12:28:38 +0000
Message-ID: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513
X-GitHub-Login: 0xCCF4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Recently, various applications have been crashing with a `SIGBUS` signal. Others and I observed this behavior on various packages, including, for example, `nix`, `rustc`, `firefox`, `git`, and JRE.

This issue was first reported at https://github.com/rust-lang/rust/issues/142865, thus being likely a problem with NixOS/Nixpkgs, I reposted it here.

### Steps to reproduce

In an up-to-date `Nixpkgs/unstable` version of NixOS, many packages crash by signalling `SIGBUS`.

### Expected behaviour

Business as usual :P, No SIGBUSs

### Screenshots

_No response_

### Relevant log output

```console
process didn't exit successfully: `rustc ...` (signal: 7, SIGBUS: access to undefined memory)

#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGBUS (0x7) at pc=0x00007fe47981c9ce, pid=1674, tid=1702
#
# JRE version: OpenJDK Runtime Environment JBR-21.0.6+9-895.109-jcef (21.0.6+9) (build 21.0.6+9-b895.109)
# Java VM: OpenJDK 64-Bit Server VM JBR-21.0.6+9-895.109-jcef (21.0.6+9-b895.109, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# V  [libjvm.so+0x61c9ce][thread 1701 also had an error]
  ClassFileParser::parse_stream(ClassFileStream const*, JavaThread*) [clone .part.0]+0x2e
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

### Notify maintainers

Without knowing the root cause of the problem, I prefixed the issue with `nixpkgs:` and tagged the NixOS Release Team for coordinating with the responsible people @leona-ya @RossComputerGuy, since I do not know which maintainer is responsible.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e., `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420513
