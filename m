From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables: restarting nftables.service destroys rules created by other services
Date: Mon, 05 Feb 2024 23:02:14 +0000
Message-ID: <286584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286584
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Restarting the `nftables.service` will clear tables that are set up by other services such as `systemd-networkd` or e.g. `tailscaled`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add a `systemd-networkd` network with a `networkConfig.IPMasquerade - "both"` option;
3. Observe `networkd` creating a `table ip io.systemd.nat`, with `sudo nft list tables`
5. `sudo systemctl restart nftables`
6. `sudo nft list tables` and observe that `table ip io.systemd.nat` is now gone.

### Expected behavior

Restarting the `nftables` service should not remove the tables from other services, or it should ensure the services know to set up their tables again.

The latter seems pretty hard to achieve however. For `networkd` `networkctl reconfigure $interface` will reset these rules (`sudo systemctl reload systemd-networkd.service` on the other hand will not) so NixOS will know to go through all the interfaces affected interfaces.

For tools like `tailscaled` the only way I know right now involves at least a full reconfiguration (so a service restart most likely.)

### Notify maintainers

No meta.maintainers in nftables firewall module

### Metadata


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20240131.b8b232a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/run/current-system/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286584
