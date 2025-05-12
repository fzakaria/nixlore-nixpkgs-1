From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: setting `prefer-bundled-bin` does not work
Date: Mon, 12 May 2025 21:06:50 +0000
Message-ID: <406570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406570
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When enabling `prefer-bundled-bin` k3s uses the binaries located in `/var/lib/rancher/k3s/data/current/bin/aux` before the `$PATH`. The binaries are coming from the [`k3s-root` release](https://github.com/k3s-io/k3s-root/releases/download/v0.14.1/k3s-root-amd64.tar) and are being included in the `k3s` binary using go-bindata.

> k3s-root is _mostly_ binaries built to be bundled in k3s (which we don't care about doing, we can add those as build or runtime dependencies using a real package manager).

I agree that it makes not much sense to patch the binaries from `k3s-root` if we can directly depend on packages in `nixpkgs`. But we should probably document somewhere that the `prefer-bundled-bin` has no effect.
Is [USAGE.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/docs/USAGE.md) a good location for a note regarding this?

---

This came up while trying to find a workaround for https://github.com/NixOS/nixpkgs/pull/405952, without needing to rebuild that many packages. The "official" workaround was to enable `prefer-bundled-bin`.


### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.54, NixOS, 25.05 (Warbler), 25.05.20250501.f02fddb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /var/empty/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/var/empty/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/var/empty/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/deploy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hhs94qkvqhpqf5zm5943sly74mz772k9-lix-2.91.1/share`
 - nixpkgs: `/nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source`

### Notify maintainers

@NixOS/k3s 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406570
