From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hardware.nvidia-container-toolkit.enable` doesn't work with Jetson devices
Date: Thu, 26 Sep 2024 20:39:29 +0000
Message-ID: <344729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344729
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Doing something like `podman run --device=nvidia.com/gpu=all ubuntu` on a jetson device with `hardware.nvidia-container-toolkit.enable = true` does not successfully pass through the nvidia hardware to the container.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `hardware.nvidia-container-toolkit.enable` for a nixos config targeting a jetson device
2. Run a container with the nvidia gpu passed through (using `--device=nvidia.com/gpu=all`
3. Notice that none of the char devices (such as `/dev/nvidiactl`) is available for usage in the container

### Expected behavior
It just works (TM)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
In [jetpack-nixos](https://github.com/anduril/jetpack-nixos), `nvidia-ctk` is invoked with slightly different arguments that are tailored to work with jetson devices. IMO, this work should be integrated with the nvidia-container-toolkit module in order to get this working OOTB.

### Notify maintainers

@ereslibre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.120, NixOS, 24.05 (Uakari), 24.05.20240919.1dafd10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/jjka9bivixcs2v7qmj89j35g71x6f322-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344729
