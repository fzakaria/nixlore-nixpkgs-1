From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS modules should not set environment variables to nix store paths
Date: Thu, 16 May 2024 14:22:18 +0000
Message-ID: <312224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312224
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When updating system using `nixos-rebuild switch` or `nixos-rebuild test`, environment variables usually are not being updated in running processess and user sessions, and in order for them to be updated, a session relog or system restart would need to happen.

Thus, environement variables could contain outdated store path, and it's the reason why nix store paths should not be used in environment variables and be actively discouraged.

for configuration files, `/etc` directory could be used as an alternative.

I have found that these NixOS modules use nix store paths in environment variables
- [nixos/modules/config/shells-environment.nix:142](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/i18n/input-method/fcitx5.nix#L142) - `fcitx5Package`
- [nixos/modules/programs/freetds.nix:45](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/freetds.nix#L45) -  `pkgs.freetds`
- [nixos/modules/programs/less.nix:118](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/less.nix#L118) default value of `lessopen` has store path `pkgs.lesspipe`
- [nixos/modules/programs/plotinus.nix:31](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/plotinus.nix#L31) - `pkgs.plotinus`
- [nixos/modules/programs/plotinus.nix:32](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/plotinus.nix#L32) - `pkgs.plotinus`
- [nixos/modules/programs/ssh.nix:342](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/ssh.nix#L342) - default value of `askPassword` has store path `pkgs.x11_ssh_askpass`
- [nixos/modules/services/desktops/gnome/tracker.nix:61](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/services/desktops/gnome/tracker.nix#L61) - `subcommandPackagesTree`
- [nixos/modules/services/network-filesystems/kubo.nix:288](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/services/network-filesystems/kubo.nix#L288) - `fakeKuboRepo`

*This issue was originally reported in https://github.com/NixOS/nixpkgs/issues/311207 however I believe a separating it from that issue is better.*

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312224
