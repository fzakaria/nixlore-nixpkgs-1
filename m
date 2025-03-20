From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yandex-disk: some shared libraries are missing
Date: Thu, 20 Mar 2025 11:58:22 +0000
Message-ID: <391549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391549
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
yandex-disk: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

```
 ldd $(which yandex-disk)
        linux-vdso.so.1 (0x00007f07a1e0f000)
        libz.so.1 => /nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1/lib/libz.so.1 (0x00007f07a1dea000)
        librt.so.1 => /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/librt.so.1 (0x00007f07a1de5000)
        libdl.so.2 => /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libdl.so.2 (0x00007f07a1de0000)
        libpthread.so.0 => /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libpthread.so.0 (0x00007f07a1ddb000)
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libm.so.6 (0x00007f07a1cf0000)
        libgcc_s.so.1 => /nix/store/4vm6fj41qg4b4m99zlklvcxwfg6jvrja-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 (0x00007f07a1cc2000)
        libc.so.6 => /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libc.so.6 (0x00007f07a1a00000)
        /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f07a1e11000)
```

### Steps to reproduce

I updated my system to b6eaf97c6960d97350c584de1b6dcff03c9daf42 just now, then rebooted and saw that the binary didn't run. Just have `home.packages = [pkgs.yandex-disk];`.

### Expected behaviour

All shared libraries are found and the binary is working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Well, I also have `boot.kernelPackages = pkgs.linuxPackages_latest;`, but it did work before with this one.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250318.b6eaf97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source`


### Notify maintainers

@sergei-mironov @jagajaga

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391549
