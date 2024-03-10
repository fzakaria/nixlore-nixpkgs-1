From: "Cosmius" <Cosmius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS
Date: Sun, 10 Mar 2024 03:38:36 +0000
Message-ID: <294640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294640
X-GitHub-Login: Cosmius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Ensure the nixpkgs is subscribed to `https://nixos.org/channels/nixpkgs-23.11-darwin`
2. Execute `nix-shell -p virt-manager`
3. Execute `virt-manager --no-fork`

It says
```
(virt-manager:19438): dconf-WARNING **: 02:00:34.279: failed to commit changes to dconf: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/mqf3cdsq2hg8ww4ndymblc59r27dyini-glib-2.78.4/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/mqf3cdsq2hg8ww4ndymblc59r27dyini-glib-2.78.4/var/lib/dbus/machine-id”: No such file or directory
```
and all the preferences, like URI, are never saved.

When I create a dummy `/etc/machine-id` it says,
```
(virt-manager:9238): dconf-WARNING **: 01:34:33.120: failed to commit changes to dconf: Cannot autolaunch D-Bus without X11 $DISPLAY
```

The package worked perfectly with `https://nixos.org/channels/nixpkgs-23.05-darwin`.
And FYI, the package failed to build with `nixpkgs-unstable`

### Expected behaviour
`virt-manager` should save the preference.

### Additional context
I tried to compare this file `https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virt-manager/default.nix` from different nixpkgs versions, but found nothing interesting.

As a workaround, I use the following expression instead of `virt-manager` in my home manager configuration.

```
(import (fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixpkgs-23.05-darwin") {}).virt-manager
```

It seems that it could be a bug of glib or dconf etc, but I am afraid that I know too little of them.

### Notify maintainers
@qknight @offline @fpletz @globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
cosmia@Cosmias-Air> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                      ~/projects/system/system-tools
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(cosmia): `"darwin, home-manager-23.11.tar.gz, nixpkgs-23.11-darwin"`
 - nixpkgs: `/Users/cosmia/.nix-defexpr/channels/nixpkgs`
 ```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294640
