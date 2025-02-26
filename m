From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qemu
Date: Wed, 26 Feb 2025 22:57:16 +0000
Message-ID: <385407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385407
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

On staging, specifically at dd4fe9226477a2ca666c4a831a5eef6f593c24b7, attempting to build the qemu source with `nix-build -A qemu.src` fails due to a hash mismatch.

The current hash was introduced by #381882, but it looks like it was correct then, so I'm not sure what might have caused the hash to change in the upstream package.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
✔ adam@hex ~/vcs/nixpkgs [:dd4fe9226477|⚑ 1]
57°C 60% Wed 26 Feb 22:43 1$ nix-build -A qemu.src
this derivation will be built:
  /nix/store/n6j83d2g8w5g7lqmziblhlfxdwf5klij-qemu-9.2.1.tar.xz.drv
building '/nix/store/n6j83d2g8w5g7lqmziblhlfxdwf5klij-qemu-9.2.1.tar.xz.drv'...

trying https://download.qemu.org/qemu-9.2.1.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  128M  100  128M    0     0  7569k      0  0:00:17  0:00:17 --:--:-- 7575k
error: hash mismatch in fixed-output derivation '/nix/store/n6j83d2g8w5g7lqmziblhlfxdwf5klij-qemu-9.2.1.tar.xz.drv':
         specified: sha256-t7B4Lq1jpTc/3+COCE05Sak5XsGWGAKGuEH3ikZNFpw=
            got:    sha256-codP6cOVztDH/XwixDdEByaX9+4ZJqciN72BeEsvr2I=
```

### Additional context

Found this failure as part of testing the latest Git release candidate on staging for #385402 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 24.11 (Vicuna), 24.11.714826.04ef94c4c158`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, winapps"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@alyssais 

Also tagging @trofi as the person who calculated the current hash, and therefore might have that derivation still available to compare against what's currently provided by the upstream.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385407
