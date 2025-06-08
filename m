From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.yazi: Duplicate yazi-25.5.28 derivations when enabling programs.yazi.enable in NixOS 25.05
Date: Sun, 08 Jun 2025 19:36:57 +0000
Message-ID: <415094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415094
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Enabling `programs.yazi.enable = true` in NixOS 25.05 results in duplicate yazi-25.5.28 derivations and outputs in the Nix store, including vendor-related derivations and outputs:

Derivations
- `/nix/store/2lv9z50bid4ms09ahvn2xs0yhdi2lm5c-yazi-25.5.28-vendor-staging.drv`
- `/nix/store/65rpn12q7w170q2dfb9gimjysky5w1cc-yazi-25.5.28-vendor.drv`

Outputs
- `/nix/store/8babir41h531an24ljqvlpvxfvpgc9ap-yazi-25.5.28`
- `/nix/store/i80dgi7xngzr1li4kpa4v3x5dx7y5062-yazi-25.5.28`

### Steps to reproduce

1. Enable the NixOS option: `programs.yazi.enable = true`
2. Rebuild the system
3. Check the build output, e.g.: `[A]  #5  yazi              25.5.28 x2`
4. Check the Nix store: `ls /nix/store/*yazi*`
5. Observe multiple `yazi-25.5.28` derivations and outputs, including -vendor and -vendor-staging.

### Expected behaviour

Online one derivation is expected, IINM

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

System changes when installing Yazi through NixOS `programs.yazi.enable` option:

![Image](https://github.com/user-attachments/assets/7bf35310-7531-47fb-8ffa-5fcd3dc1698c)

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250606.70c74b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/x1lsj3bnjq6n909mjsnr6maf632bg41m-source`


### Notify maintainers

@khaneliman 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415094
