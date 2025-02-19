From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breakpointHook: nsenter fails on non-NixOS
Date: Wed, 19 Feb 2025 08:17:36 +0000
Message-ID: <383272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383272
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I use breakpointHook and try to attach to the the build environment on my Arch Linux machine `nsenter` fails.

### Steps to reproduce

```nix
sudo /nix/store/lbyvyn6qklr21mrnkpv8j2k4b0d0xj98-attach/bin/attach 1778197
nsenter: reassociate to namespace 'ns/mnt' failed: Invalid argument
```
However, directly executing `attach.sh`  to use the nsenter binary provided by Arch works. Maybe it is possible to add a fallback for non-NixOS systems to use the distro provided nsenter?
```nix
sudo  /nix/store/h77lblnc100nkq3c84arxcmq5z81lsn8-attach.sh 1778197
```

### Expected behaviour

The breakpointHook should also work on non-NixOS machines

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2-native_amd-xanmod1-1-edge, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/v9qmqrpnvnl2h2hb9l53224cw4dcavh5-nixpkgs/nixpkgs`


### Notify maintainers

@DavHau since you have introduced nsenter in https://github.com/NixOS/nixpkgs/pull/370184
https://github.com/Thaigersprint/thaigersprint-2025/issues/1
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383272
