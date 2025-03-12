From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xquartz: fails to build on aarch64-darwin
Date: Wed, 12 Mar 2025 16:28:02 +0000
Message-ID: <389277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389277
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to install xquartz on aarch64-darwin it fails to build on nixpkgs-unstable.
This started happening some months ago.

### Steps to reproduce

Install `xquartz` from nixpkgs-unstable on an aarch64-darwin machine.

### Expected behaviour

The package builds successfully

### Screenshots

_No response_

### Relevant log output

```console
Below rebuild logs with `--show-trace`:

building the system configuration...
error: builder for '/nix/store/a2rzkrmksn0fbiiirn0mx3g2d2lvpc68-libAppleWM-be972ebc3a97292e7d2b2350eff55ae12df99a42.drv' failed with exit code 1;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sl41kd9ny5ml23kyzv6jijr5n4pvsda3-libAppleWM-be972ebc3a97292e7d2b2350eff55ae12df99a42.tar.bz2
       > source root is libapplewm-be972ebc3a97292e7d2b2350eff55ae12df99a42
       > setting SOURCE_DATE_EPOCH to timestamp 1609802788 of file "libapplewm-be972ebc3a97292e7d2b2350eff55ae12df99a42/src/applewm.c"
       > Running phase: patchPhase
       > Running phase: autoreconfPhase
       > autoreconf: export WARNINGS=
       > autoreconf: Entering directory '.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force
       > configure.ac:36: error: must install xorg-macros 1.8 or later before running autoconf/autogen
       > configure.ac:36: the top level
       > autom4te: error: /nix/store/cppcpl91l94n1spq4ljc1qm29q4xv0p1-gnum4-1.4.19/bin/m4 failed with exit status: 1
       > aclocal: error: /nix/store/7qg1lyhjbxgq9nhlbq7ix6caaz5qrwdh-autoconf-2.72/bin/autom4te failed with exit status: 1
       > autoreconf: error: aclocal failed with exit status: 1
       For full logs, run 'nix log /nix/store/a2rzkrmksn0fbiiirn0mx3g2d2lvpc68-libAppleWM-be972ebc3a97292e7d2b2350eff55ae12df99a42.drv'.
error: 1 dependencies of derivation '/nix/store/i83m073gj5w5w79jniz9hpl8n1fqvsz9-quartz-wm-1.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j242ralf15v8smv3wqmq8qj2cbwdmda8-xorg-server-21.1.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2cwsjdmx9k3avpqx49bfbsq1xizsn27i-xquartz-21.1.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jwbvkxpnaxkykaiwn2k5kjcm71w46zm8-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c8mr155g97xdbrv68gw8ys79b4b0iw9s-darwin-system-25.05.2fb6b09.drv' failed to build
```

### Additional context

I have a working build where my nixpkgs-unstable is pinned to 22 January 2025. It started failing at some point after that.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/cffhxnxahh8g8iqbf35j65p3x012xjd6-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389277
