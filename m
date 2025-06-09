From: "dougch" <dougch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutls: Reads system level config file outside of nix control
Date: Mon, 09 Jun 2025 19:14:23 +0000
Message-ID: <415383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415383
X-GitHub-Login: dougch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

While troubleshooting an environment specific failure of TLS, we discovered that gnuTLS, when built with Nix and running on Ubuntu24, behaved differently than on any other platform.

It turns out the Canonical packaged gnuTLS for 24 installs a config file in /etc that disables TLS1.0 and TLS1.1 (docs [PR](https://github.com/issues/created?issue=canonical%7Cubuntu-server-documentation%7C278)), which is fine, but leads to unexplained behavior differences.

### Steps to reproduce

on Ubuntu24, setup nix with flakes enabled.
```
git clone https://github.com/aws/s2n-tls
cd s2n-tls
nix develop
clean;configure;build
unit ocsp
```
Note the failures for TLS1.0 and 1.1 cipher suites.

`sudo rm /etc/gnutls/config`

Repeat; tests now pass.

### Expected behaviour

When we're running in a devShell, we'd expect a consistent environment from one platform to the next; having gnuTLS not reference the system level config should be the default.

### Screenshots

Canonical provided package config is getting loaded by nix gnutls:
```
> dpkg -L libgnutls30t64 |grep config
/etc/gnutls/config

> /opt/s2n % cat /etc/gnutls/config
[overrides]
disabled-version = tls1.0
disabled-version = tls1.1
disabled-version = dtls0.9
disabled-version = dtls1.0
```
### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

ubuntu24 package conflicting with nixpkgs gnutls:
```
> apt info libgnutls30t64
Package: libgnutls30t64
Version: 3.8.3-1.1ubuntu3.3
Priority: important
Build-Essential: yes
Section: libs
Source: gnutls28
Origin: Ubuntu
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Original-Maintainer: Debian GnuTLS Maintainers <pkg-gnutls-maint@lists.alioth.debian.org>
Bugs: https://bugs.launchpad.net/ubuntu/+filebug
Installed-Size: 2408 kB
Provides: libgnutls30 (= 3.8.3-1.1ubuntu3.3)
Depends: libc6 (>= 2.38), libgmp10 (>= 2:6.3.0+dfsg), libhogweed6t64 (>= 3.6), libidn2-0 (>= 2.0.0), libnettle8t64 (>= 3.9~), libp11-kit0 (>= 0.25.1), libtasn1-6 (>= 4.14), libunistring5 (>= 1.1)
Suggests: gnutls-bin
Breaks: libgnutls30 (<< 3.8.3-1.1ubuntu3.3)
Replaces: libgnutls30
Homepage: https://www.gnutls.org/
Task: cloud-minimal, minimal, server-minimal
Download-Size: 995 kB
APT-Manual-Installed: yes
APT-Sources: http://archive.ubuntu.com/ubuntu noble-updates/main amd64 Packages
Description: GNU TLS library - main runtime library
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/415383
