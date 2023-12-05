From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: add qemu as runtime dependency on macOS
Date: Tue, 05 Dec 2023 21:20:24 +0000
Message-ID: <272354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272354
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ podman machine init
Error: exec: "qemu-system-aarch64": executable file not found in $PATH
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p podman
2. podman machine init



### Additional context
If I execute the following, then podman would work well on mac M1
- nix-shell -p podman qemu
- podman machine init --now
- podman machine start (already created one)
- podman run --rm hello-world

Podman supports mac now via QEMU: https://www.redhat.com/sysadmin/run-containers-mac-podman


### Notify maintainers

@marsam @cyrillzadra 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272354
