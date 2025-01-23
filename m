From: "qenya" <qenya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: Cannot define a netdev (or network, etc) across multiple NixOS modules
Date: Thu, 23 Jan 2025 00:49:06 +0000
Message-ID: <375960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375960
X-GitHub-Login: qenya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Attempting to define a value for `systemd.network.netdevs.<name>.netdevConfig`, or one of several other attrsets in the networkd module, across several NixOS modules often causes Nix to throw a type error as shown below.

I believe this is because of the function `utils.systemdUtils.lib.assertHasField`, which is checked for each mandatory field in a netdev unit file (`Name` and `Kind`) as part of the definition of the type of `netdevConfig` (and other similar fields). The type definition is checked _before_ values are merged, so `netdevConfig` fails type checking if it is touched in any module where these fields are not set, even if they are in fact set elsewhere.

I think it would make more sense for all uses of `assertHasField` to be NixOS assertions instead, which would be checked after values are merged, but this is a little out of my wheelhouse so there may be better solutions.

I have filed this bug against the networkd module because it is the only place where `assertHasField` is used.

(This is relevant to me, not just an academic concern, because I have a reusable module setting up the same netdev across several machines, but need to override the MTU on one particular machine. There are workarounds possible, but this module should simply accept the overridden value.)

### Steps to reproduce

Build a NixOS configuration that imports the following from one module:
```nix
systemd.network.netdevs."00-test".netdevConfig = {
  Name = "test";
  Kind = "dummy";
}
```
and the following from another:
```nix
systemd.network.netdevs."00-test".netdevConfig.Description = "Dummy";
```
### Expected behaviour

The configuration builds without errors and produces a netdev unit file at `/etc/systemd/network/00-test.netdev`.

### Screenshots

_No response_

### Relevant log output
```console
error: A definition for option `systemd.network.netdevs."00-test".netdevConfig' is not of type `attribute set of (systemd option)'. Definition values:
        - In `/path/to/file.nix':
            {
              Description = "Dummy";
            }
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/qenya/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/qenya/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/qenya/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/qenya/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/qvpmfwqfigj1y1jqpdz075ycxgqkhdw5-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5fpjpa356qcpljidymbalqxq47yjp9lm-lix-2.91.1/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i0h8hf708hppbk070zsksgqm2k95rxpr-source`

### Notify maintainers

@NixOS/systemd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375960
