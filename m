From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: armv6-m cross config doesn't result in armv6-m wrapped-cc.
Date: Wed, 23 Apr 2025 16:15:16 +0000
Message-ID: <401170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401170
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When building a cross-stdenv for armv6-m, it is generally expected that the wrapped cc provided targets armv6-m. The wrapped cc provided through the stdenv does not though, and in fact targets armv6kz. Armv6kz is an extension of armv6, an arch that supports ARM and some extensions, while armv6-m is the thumb-only embedded architecture. This means that the `armv6-m` config generates ARM instructions, which cannot be executed on an armv6-m processor.

### Steps to reproduce

1. Use the following pkgs definition:
```nix
crossPkgs = import nixpkgs {
    inherit currentSystem;
    crossSystem.config = "armv6m-none-eabi";
};
```
2. Expose `crossPkgs.stdenv.cc`
3. Run `$ NIX_DEBUG=1 armv6m-none-eabi-gcc`

You can optionally objdump a [trivial program](https://github.com/RossSmyth/armRepro/) and notice that the instructions are all 32-bit ARM instructions. If you force thumb decoding (arm-none-eabi-objdump -Mforce-thumb), they are invalid. 

### Expected behaviour

The extra flags before would be `-march=armv6-m`

### Screenshots

![Image](https://github.com/user-attachments/assets/55dc23a4-4b33-4a1d-923f-a17596b7dbaa)

objdump with force-thumb
![Image](https://github.com/user-attachments/assets/d123e949-9ff7-4fd0-950e-6cd399b1faeb)

objdump without force-thumb. The `movne` instruction does not exist in thumbv1, there are not enough bits to encode the "ne". And also notice the second column is 32-bits wide.
![Image](https://github.com/user-attachments/assets/28dd51bf-57be-4610-87b8-2bc6340610ec)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250421.c11863f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.1`
- nixpkgs: `/nix/store/kcmmd6alr3lx56vkf72503h3pxgf6iv4-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/401170
