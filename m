From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firejail: unable to apply netfilter rules due to hardcoded paths
Date: Tue, 17 Jun 2025 13:53:45 +0000
Message-ID: <417544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417544
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

Issue is identical to the one described in https://github.com/netblue30/firejail/issues/6637

Basically when trying to use `firejail` with  `--netfilter` on NixOS it results in `Error: iptables command not found, netfilter not configured`. This seems to be caused by the following code block: https://github.com/netblue30/firejail/blob/05d31452662fb67fd9c4d8ed54e6000672ff728d/src/firejail/netfilter.c#L139-L146 that expects `iptables` binary to be available at one of two hardcoded locations.

Reasoning for this seems to be `Picking the first executable in $PATH and executing it as root is a security vulnerability `, which is understandable, but we should be able to figure out a path for NixOS users. First thing that comes to mind is that maybe we should add a patch that checks the `iptables` package path first and uses that?

### Steps to reproduce

make some random netfilter rule file:

`deny.sh`
```
#!/bin/bash
iptables -F

iptables -A INPUT -j DROP
iptables -A OUTPUT -j DROP
```
then run `firejail --net=<your_interface> --netfilter=deny.sh bash` and you should see the error.

### Expected behaviour

Error should not appear and the netfilter rule should apply correctly.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.20250320.7105ae3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(errnoh): `""`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`

### Notify maintainers

@7c6f434c @onny (Including `onny` as they seem to have been doing package updates more recently)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417544
