From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: VLAN interfaces are not brought up if systemd-resolved is enabled
Date: Sat, 19 Oct 2024 23:09:26 +0000
Message-ID: <349882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349882
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
network-setup.service is disabled when resolvconf is disabled:

https://github.com/NixOS/nixpkgs/blob/bb8c2cf7ea0dd2e18a52746b2c3a5b0c73b93c22/nixos/modules/tasks/network-interfaces-scripted.nix#L87-L94

And enabling systemd-resolved disables resolvconf. And without network-setup.service, VLAN interfaces (and presumably bridges, MACVLANs and all the other stuff) will not be brought up.

### Steps To Reproduce
1. Have a NixOS config with `networking.vlans = ...` and `services.resolved.enable = true`.
2. Watch as the VLAN interfaces are not brought up.
3. Disable systemd-resolved and watch the interfaces getting brought up (possibly after a reboot).

### Expected behavior
Enabling systemd-resolved should not break VLAN interfaces.

### Additional context
The code to disable network-setup.service based on resolvconf comes from ec00b4bb1186719bbee30a89ca7f519c30001abd ("nixos/network-interfaces-scripted: remove network-setup unit if unused"). Doesn't that sound like an optimisation rather than a _fix_? Can we just drop `config.networking.resolvconf.enable` from the condition?

### Notify maintainers

### Metadata
NixOS 24.05.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349882
