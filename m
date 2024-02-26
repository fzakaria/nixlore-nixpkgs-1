From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mosquitto: file owners and permissions
Date: Mon, 26 Feb 2024 18:01:49 +0000
Message-ID: <291623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291623
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mosquitto will stop loading world-readable files in an upcoming release:
```
mosquitto version 2.0.18 starting
Config loaded from /nix/store/<hash>-mosquitto.conf.
Warning: File /nix/store/<hash>-mosquitto-acl-0.conf has world readable permissions. Future versions will refuse to load this file, use `chmod 0700 /nix/store/<hash>-mosquitto-acl-0.conf`.
Warning: File /nix/store/<hash>-mosquitto-acl-0.conf owner is not mosquitto. Future versions will refuse to load this file. To fix this, use `chown mosquitto /nix/store/<hash>`
Warning: File /nix/store/<hash>-mosquitto-acl-0.conf group is not mosquitto. Future versions will refuse to load this file. To fix this, use `chown mosquitto /nix/store/<hash>`
Warning: ACL pattern '#' does not contain '%c' or '%u'.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mosquitto
2. Observe logs via `journalctl`

### Expected behavior

Mosquitto's acl config is not world readable, and (possibly?) owned by `mosquitto:mosquitto`

### Additional context

Happy to make the change - I believe [the acl setup](https://github.com/NixOS/nixpkgs//blob/40ed73b88a0dc1c8a8700b11c1f23cf0f3e4ce7e/nixos/modules/services/networking/mosquitto.nix#L180-L189) would need tweaking to specify a mode, user and group and I'd just need pointing in the direction of how to do that.

### Notify maintainers

@pennae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.46, NixOS, 24.05 (Uakari), 24.05pre588267.73de017ef2d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291623
