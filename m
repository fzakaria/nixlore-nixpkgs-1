From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/swapDevices: Parent directories are not ensured while creating swapfile
Date: Sat, 26 Apr 2025 23:19:51 +0000
Message-ID: <402166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402166
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When `swapDevices` is used to create swapfiles, the resulting service will fail when the parent directories of the swapfile does not exist yet.

This is because the service calls `dd` on the device path right away, without creating its parent directories first:

https://github.com/NixOS/nixpkgs/blob/196dd214e860d6b6750a2cc5cd1835ffbf76ad0d/nixos/modules/config/swap.nix#L300-L301

Relevant thread: https://discourse.nixos.org/t/swapfile-start-fails-on-reboot/35512

### Steps to reproduce

From the [official example](https://wiki.nixos.org/wiki/Swap#Swap_file):

```nix
swapDevices = [{
  device = "/var/lib/swapfile";
  size = 16*1024; # 16 GB
}];
```

This will fail when `/var/lib` is not present yet. This can be worked around by always using a file in the root directory (e.g. `/swapfile`).

### Expected behaviour

The parent directories should be created before running `dd`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/402166
