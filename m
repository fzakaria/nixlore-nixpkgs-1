From: "ljrk0" <ljrk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binwalk: Unavailable dependency "sleuthkit"
Date: Sat, 01 Feb 2025 17:36:20 +0000
Message-ID: <378588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378588
X-GitHub-Login: ljrk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to update binwalk fails on macOS because of a new dependency added in a816427ee208a1105a0a3866056f7b1e6b1c10be with that's not available on that platform.



### Steps to reproduce

Update to a recent version or install current binwalk.

### Expected behaviour

Binwalk should either be simply installed, or there'd be a warning about incomplete functionality, or even sleuthkit could add macOS support.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘sleuthkit-4.12.1’ in /nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source/pkgs/by-name/sl/sleuthkit/package.nix:105 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
```

### Additional context

_No response_

### System metadata

```
fetching github input 'github:NixOS/nixpkgs/nixpkgs-unstable'
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/7y3fffj5ph3285p0cb0x9jhqz3agdybm-DarwinTools-1
  /nix/store/0jnsnghnmvz6swa6p1si8187pnjrl74l-nix-info
copying path '/nix/store/7y3fffj5ph3285p0cb0x9jhqz3agdybm-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/0jnsnghnmvz6swa6p1si8187pnjrl74l-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/redac.ted/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/93ni93d5g2v62kz9a0v3cwn5p0qrq8nl-lix-2.91.0/share`
 - nixpkgs: `/nix/store/afzapn9d41mhkpw475dcaxwrmcz5yr3m-source`
```

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@koral @felbinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378588
