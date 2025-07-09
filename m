From: "lzc256" <lzc256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: setup failed
Date: Wed, 09 Jul 2025 15:31:55 +0000
Message-ID: <423812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423812
X-GitHub-Login: lzc256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using undmg, nix returned the following error: 
```
> /nix/store/h2mfmyzgdjlym84291gqz1v8cc9bsjcw-stdenv-darwin/setup: eval: line 278: syntax error: unexpected end of file
```
, which made unpackCmd failed to run.

### Steps to reproduce

Build package `wechat` with overrideAttrs customising its unpackCmd:
```nix
    (wechat.overrideAttrs (prev: {
      nativeBuildInputs = [ undmg ];
      unpackCmd = ''mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX); function finish { /usr/bin/hdiutil detach $mnt -force; rm -rf $mnt }; trap finish EXIT; /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $curSrc; cp -a $mnt/* $PWD/'';
    }))

```
the build will fail with `> /nix/store/h2mfmyzgdjlym84291gqz1v8cc9bsjcw-stdenv-darwin/setup: eval: line 278: syntax error: unexpected end of file`, and unpackCmd won't run.

### Expected behaviour

The package is built successfully.

### Screenshots

_No response_

### Relevant log output

```console
> Running phase: unpackPhase
       > unpacking source archive /nix/store/a7zkpa8s6c74kzdn720jg9c6lprnfmn5-xWeChatMac_universal_4.0.5.27_29258.dmg
       > /nix/store/h2mfmyzgdjlym84291gqz1v8cc9bsjcw-stdenv-darwin/setup: eval: line 278: syntax error: unexpected end of file
       > error: only HFS file systems are supported.
       > do not know how to unpack source archive /nix/store/a7zkpa8s6c74kzdn720jg9c6lprnfmn5-xWeChatMac_universal_4.0.5.27_29258.dmg
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423812
