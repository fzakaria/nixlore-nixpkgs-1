From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreswan
Date: Thu, 03 Jul 2025 19:41:26 +0000
Message-ID: <422187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422187
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A libreswan`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/298694057

### Relevant log output

```console
xmlto --searchpath /build/libreswan-5.2/configs/d.ipsec.conf:/build/libreswan-5.2/configs man ipsec.conf.5.xml -o ../OBJ.linux.x86_64/configs
xmlto: /build/libreswan-5.2/configs/ipsec.conf.5.xml does not validate (status 1)
xmlto: Fix document syntax or use --skip-validation option
I/O warning : failed to load "/build/libreswan-5.2/configs/exampleleftright.example": No such file or directory
/build/libreswan-5.2/configs/ipsec.conf.5.xml:12: element include: XInclude error : could not load /build/libreswan-5.2/configs/exampleleftright.example, and no fallback was found
I/O warning : failed to load "/build/libreswan-5.2/configs/configsections.example": No such file or directory
/build/libreswan-5.2/configs/ipsec.conf.5.xml:388: element include: XInclude error : could not load /build/libreswan-5.2/configs/configsections.example, and no fallback was found
I/O warning : failed to load "/build/libreswan-5.2/configs/oe_conns.example": No such file or directory
/build/libreswan-5.2/configs/ipsec.conf.5.xml:11: element include: XInclude error : could not load /build/libreswan-5.2/configs/oe_conns.example, and no fallback was found
make[2]: *** [../mk/manpages.mk:74: ../OBJ.linux.x86_64/configs/ipsec.conf.5.man] Error 11
make[1]: *** [../mk/targets.mk:84: all] Error 2
make[1]: Leaving directory '/build/libreswan-5.2/configs'
make: *** [/build/libreswan-5.2/mk/targets.mk:84: recursive-all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.4b1164c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/gi1bdb5fzaqn0qhhhqwr3v46p6zndvsh-source`

### Notify maintainers

@afranchuk @rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422187
