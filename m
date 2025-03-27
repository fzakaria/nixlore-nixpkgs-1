From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openrazer-3.9.0-6.14
Date: Thu, 27 Mar 2025 22:24:09 +0000
Message-ID: <393846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393846
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)
- Unstable (25.05)

### Steps to reproduce

- build `linuxPackages_latest.openrazer`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

- stable: https://hydra.nixos.org/build/293625478
- unstable: https://hydra.nixos.org/build/293640577

### Relevant log output

```console
razermouse_driver.c: In function 'find_mouse':
razermouse_driver.c:4555:65: error: passing argument 3 of 'device_find_child' from incompatible pointer type [-Werror=incompatible-pointer-types]
 4555 |     dev = device_find_child(&m_intf->dev, (void *)hid_bus_type, dev_is_on_bus);
      |                                                                 ^~~~~~~~~~~~~
      |                                                                 |
      |                                                                 int (*)(struct device *, void *)
In file included from /nix/store/1wjcww3hgrf7ymfmss9zw2g13b03rg2k-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/usb.h:19,
                 from /nix/store/1wjcww3hgrf7ymfmss9zw2g13b03rg2k-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/usb/input.h:9,
                 from razermouse_driver.c:10:
/nix/store/1wjcww3hgrf7ymfmss9zw2g13b03rg2k-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/device.h:1101:49: note: expected 'device_match_t' {aka 'in>
 1101 |                                  device_match_t match);
      |                                  ~~~~~~~~~~~~~~~^~~~~
  LD [M]  razerkraken.o
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 24.11 (Vicuna), 24.11.git.7105ae395770`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/6yig5lz6afq4dd7r4rqw5a25pi0z6yvn-nixpkgs-self`

### Notify maintainers

@evanjs @roelvandijk @Lucus16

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393846
