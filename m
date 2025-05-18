From: "ram-on" <ram-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.network.ssh is still accessible after system boot
Date: Sun, 18 May 2025 13:47:43 +0000
Message-ID: <408394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408394
X-GitHub-Login: ram-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The SSH for initrd keeps on running even after the system is fully loaded.

It seems that boot.initrd.network.flushBeforeStage2 is ignored.

### Steps to reproduce

1. Use the attacehd [configration.nix](https://github.com/user-attachments/files/20273025/configration.nix.txt).  It will assign 192.168.122.87 to initrd and 192.168.122.88 to nixos.
2. `nixos-rebuild switch`
3. Reboot
4. When the system loads: `ping 192.168.122.87` works.  `nc -v 192.168.122.87 22` returns:
```
Connection to 192.168.122.87 22 port [tcp/ssh] succeeded!
SSH-2.0-OpenSSH_9.9
```

### Expected behaviour

ping 192.168.122.87 should not work and neither should nc -v 192.168.122.87 22

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/8rb50qg3macvs6y7i0fll37nsw2sifyc-stdenv-linux
copying path '/nix/store/8rb50qg3macvs6y7i0fll37nsw2sifyc-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.717921.5d736263df90`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@ElvishJerricco 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408394
