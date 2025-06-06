From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: X-mount.subdir option causing errors in stage-1 and systemd-remount-fs
Date: Fri, 06 Jun 2025 02:26:15 +0000
Message-ID: <414402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414402
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

X-mount.subdir is a generic mount option for mounting a subdirectory instead of the filesystem root. Currently using it for root causes errors during remounts, moves, etc.

In stage-1 I see

```
mount: /dev/disk/by-partlabel/bcachefs on /...
mount: /dev/vda2: Invalid argument
[ERROR src/commands/mount.rs:395] Mount failed: Invalid argument
```

and  then later from systemd-remount-fs
```
systemd-remount-fs[733]: mount: /dev/vda2: Invalid argument
systemd-remount-fs[733]: [ERROR src/commands/mount.rs:395] Mount failed: Invalid argument
...
systemd-remount-fs[725]: /nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount/bin/mount for / exited with exit status 1.
systemd[1]: systemd-remount-fs.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: systemd-remount-fs.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Remount Root and Kernel File Systems
```

### Steps to reproduce

Install NixOS to a subdirectory (for example /root) by using the mount option in the installer, attempt to boot with option `X-mount.subdir=root`, and a [fix](https://github.com/NixOS/nixpkgs/pull/414391) for a separate [stage-1 issue](https://github.com/NixOS/nixpkgs/issues/414390).

### Expected behaviour

System boots without errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.05 (Warbler), 25.05.20250531.a59eb78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/53pzmaza73pl8q2yl1q62h7ncx21nxc1-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414402
