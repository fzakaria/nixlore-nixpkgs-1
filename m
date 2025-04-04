From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nebula: Systemd Service cannot access key file [permission denied] making module unusable
Date: Fri, 04 Apr 2025 19:23:26 +0000
Message-ID: <396108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396108
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The systemd service always fails as it cannot read the .key file, even if said key file is in the nix store (agenix secrets), or on the disk with mode 777. It seems the systemd sandbox/containment is too aggressive.

The only relevant log line is "Unable to load client cert" "Unable to open pki.key <path>, open: Permission denied"

This makes the module currently unusable.

### Steps to reproduce

create a `services.nebula.networks.<name>` network with attrs `ca,key,cert` set to strings which are paths to nebula credentials

### Expected behaviour

The file can be read when it has the appropriate permissions set.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20250318.da04445`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sohamg/.config/nix/nix.conf:/nix/store/j0yfk7plbgl9y11zn629r199h2f9286s-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/cpmljdgnvjqr50sxkm8rnr505ykrpg1n-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8ibxhvl176gci4vsn4kair1lbc04mdwb-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/sohamg/.config/kdedefaults/nix/nix.conf:/nix/store/j0yfk7plbgl9y11zn629r199h2f9286s-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/cpmljdgnvjqr50sxkm8rnr505ykrpg1n-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8ibxhvl176gci4vsn4kair1lbc04mdwb-baloo-6.8.0/etc/xdg/nix/nix.conf:/nix/store/j0yfk7plbgl9y11zn629r199h2f9286s-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/cpmljdgnvjqr50sxkm8rnr505ykrpg1n-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8ibxhvl176gci4vsn4kair1lbc04mdwb-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/sohamg/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/sohamg/.guix-home/profile/etc/xdg/nix/nix.conf:/home/sohamg/.guix-profile/etc/xdg/nix/nix.conf:/home/sohamg/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/sohamg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sohamg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sohamg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v1gpp5mfpv0n1dcaxbnwn7153sk8xbxn-lix-2.92.0-pre20250118-0795280/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

@numinit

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396108
