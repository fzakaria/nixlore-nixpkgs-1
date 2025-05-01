From: "THERAAB" <THERAAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/openrazer: Error: passing argument 3 of 'device_find_child' from incompatible pointer type []
Date: Thu, 01 May 2025 14:02:36 +0000
Message-ID: <403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403319
X-GitHub-Login: THERAAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Error when trying to run nixos-rebuild switch with latest commit (worked on previous nixpkgs commit dfd82985c273aac6eced03625f454b334daae2e8)

error: builder for '/nix/store/bg9k261prh3s1zjhvfilrxy4cr5vqb6s-openrazer-3.9.0-6.14.4.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  razerkraken_driver.o
       >   CC [M]  razeraccessory_driver.o
       > razermouse_driver.c: In function 'find_mouse':
       > razermouse_driver.c:4555:65: error: passing argument 3 of 'device_find_child' from incompatible pointer type []
       >  4555 |     dev = device_find_child(&m_intf->dev, (void *)hid_bus_type, dev_is_on_bus);
       >       |                                                                 ^~~~~~~~~~~~~
       >       |                                                                 |
       >       |                                                                 int (*)(struct device *, void *)
       > In file included from /nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/include/linux/usb.h:19,
       >                  from /nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/include/linux/usb/input.h:9,
       >                  from razermouse_driver.c:10:
       > /nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/include/linux/device.h:1101:49: note: expected 'device_match_t' {aka 'int (*)(struct device *, const void *)'} but argument is of type 'int (*)(struct device *, void *)'
       >  1101 |                                  device_match_t match);
       >       |                                  ~~~~~~~~~~~~~~~^~~~~
       >   LD [M]  razerkraken.o
       >   LD [M]  razeraccessory.o
       >   LD [M]  razerkbd.o
       > cc1: some warnings being treated as errors
       > make[4]: *** [/nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/scripts/Makefile.build:207: razermouse_driver.o] Error 1
       > make[3]: *** [/nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/Makefile:1996: .] Error 2
       > make[2]: *** [/nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source/driver'
       > make[1]: *** [/nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/2a1nn9fvdf2hf3pfv3ai3j0d52r6vb9l-linux-6.14.4-dev/lib/modules/6.14.4/build'
       > make: *** [Makefile:38: driver] Error 2
       For full logs, run 'nix log /nix/store/bg9k261prh3s1zjhvfilrxy4cr5vqb6s-openrazer-3.9.0-6.14.4.drv'.
error: 1 dependencies of derivation '/nix/store/fwsfc75nrhjv2idlw2idghjz1zmdzh0s-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yc88hp81d8cp8f5s2gl54ign2420bikd-linux-6.14.4-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6acwgvqc1ysj21535a6lg0fq63qdaz8p-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bk5n8h5iygk5jlwkfh2xd8h35vwax3pk-nixos-system-nix-desktop-24.11.20250430.3e362ce.drv' failed to build

### Steps to reproduce

Set below in configuration.nix and try to run 'nixos-rebuild switch'
hardware.openrazer.enable = true;

### Expected behaviour

package builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 24.11 (Vicuna), 24.11.20250430.3e362ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/zvcm4381s5n5ln759jvfbzqypk7wq0k2-source`

### Notify maintainers

@roelvandijk 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403319
