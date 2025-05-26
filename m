From: "tyiop794" <tyiop794@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: nvidia-cdi-hook fails with error code 1
Date: Mon, 26 May 2025 15:55:35 +0000
Message-ID: <411150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411150
X-GitHub-Login: tyiop794
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am unable to enter my distrobox container (Arch Linux) when I attach my NVIDIA card to the container with the following command:
`distrobox create --image quay.io/toolbx/arch-toolbox:latest --additional-flags "--security-opt=label=disable --device nvidia.com/gpu=all" archlinux`

Attempting to enter the newly-created container results in an exit code returned from nvidia-cdi-hook
`Error: OCI runtime error: unable to start container "4734c7882ae1c5732ef25983bab3365ae3aab59eeb45ba0b5e7483f3392dfbde": crun: error executing hook /nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook (exit code: 1)`

However, the card is successfully detected when running podman by itself with this command:
` podman run --rm  --device=nvidia.com/gpu=all --log-level debug ubuntu nvidia-smi`
so I think the issue is distrobox-specific.

### Steps to reproduce

1). Configure NVIDIA correctly (as described at wiki.nixos.org)
2). have nvidia-container-toolkit module enabled
3). enable podman
4). install distrobox
5). create archlinux distrobox
6). attempt to enter container

### Expected behaviour

I should be able to successfully enter the container.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250525-dbff52b
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kamilyousuf/.config/nix/nix.conf:/nix/store/s4vyqymixjbkxf6ndd9jzk7s4h6kc94n-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/rjfwcv6fkrka322pmbf7mj277yqf46yb-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/mp2qhfjrpkw3qsrbbgcam6cd9kysab5s-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/kamilyousuf/.config/kdedefaults/nix/nix.conf:/nix/store/s4vyqymixjbkxf6ndd9jzk7s4h6kc94n-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/rjfwcv6fkrka322pmbf7mj277yqf46yb-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/mp2qhfjrpkw3qsrbbgcam6cd9kysab5s-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/kamilyousuf/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kamilyousuf/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/kamilyousuf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kamilyousuf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kamilyousuf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8xrsbmfr7306ir5a3dxv1gfp6i8kd3kz-lix-2.94.0-dev-pre20250525-dbff52b/share`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`

### Notify maintainers

@AtilaSaraiva 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411150
