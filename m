From: "bam80" <bam80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluez: add btvirt
Date: Sun, 11 May 2025 13:17:07 +0000
Message-ID: <406171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406171
X-GitHub-Login: bam80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Hi, please add [`btvirt`](https://github.com/bluez/bluez/blob/ab6ce0c8f3e066299bd22bea6d03625edb1fbbe8/Makefile.tools#L83) executable to `bluez`(-experimental?) `dev` or `test` outputs.

For the reference, Fedora has it here:
```console
$ dnf5 provides */btvirt  -C
Updating and loading repositories:
Repositories loaded.
bluez-libs-devel-5.81-2.fc41.x86_64 : Development libraries for Bluetooth applications
Repo         : @System
Matched From : 
Filename     : /usr/libexec/bluetooth/btvirt
```
, and it is a part of [bluez-test-tools](https://packages.debian.org/bullseye/amd64/bluez-test-tools/filelist) on Debian.

The binary is presumably build with ` --enable-testing` and/or `--enable-tools`, (or possibly also `--enable-experimental`?) `configure` options:
https://renode.readthedocs.io/en/latest/tutorials/ble-hci-integration.html#creating-virtual-controllers


### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/g2p1h7w30ndzv52zwdrnrfrxqv3djqi8-nix-info
copying path '/nix/store/g2p1h7w30ndzv52zwdrnrfrxqv3djqi8-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4-301.fc41.x86_64, Fedora Linux, 41.20241027.0 (IoT Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/pblssrhzwbh37byhw2m5kj51afp5ygvr-nixpkgs/nixpkgs`
 ```

### Notify maintainers

@AndersonTorres @lovesegfault @FlorianFranzen 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/406171
