From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale: Fails to detect nftables firewall mode
Date: Fri, 02 Feb 2024 00:48:09 +0000
Message-ID: <285676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285676
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Tailscale fails to detect firewall backend using default [heuristic mode](https://tailscale.com/kb/1294/firewall-mode#firewall-mode-heuristic). The NixOS Wiki also describes [switching to nftables](http://web.archive.org/web/20240202001755/https://nixos.wiki/wiki/Tailscale#Known_issues) to fix IPv6 issues.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `networking.nftables.enable = true;` in NixOS configuration
2. Reboot to really get rid of iptables
3. Connect to tailnet
4. Check IPv6 connectivity using `tailscale netcheck` and `journalctl -u tailscaled.service | grep 'router:'`

### Expected behavior
Tailscale uses nftables instead of iptables.

### Additional context
~~Maybe we're just missing nftables binary dependency in [tailscale/default.nix](https://github.com/NixOS/nixpkgs/blob/53fbe41cf76b6a685004194e38e889bc8857e8c2/pkgs/servers/tailscale/default.nix#L45) or enforcing nftables by setting `TS_DEBUG_FIREWALL_MODE=nftables`?~~

Tailscale's [detectFirewallMode](https://github.com/tailscale/tailscale/blob/84f8311bcdb2404f0afbcf33905c95e23530a553/util/linuxfw/detector.go#L15), using [google/nftables](https://pkg.go.dev/github.com/google/nftables) <- [mdlayher/netlink](github.com/mdlayher/netlink) package, so no cli invocation
```console
[user@system:~]$ journalctl -u tailscaled.service | grep 'router:'
tailscaled[3205]: router: using firewall mode pref
tailscaled[3205]: router: default choosing iptables
tailscaled[3205]: router: v6nat = true
```
### Notify maintainers

@danderson @mbaillie @twitchyliquid64 @mfrw

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.3684.f4a8d6d5324c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285676
