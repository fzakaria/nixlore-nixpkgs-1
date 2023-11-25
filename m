From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/keepalived: not working with firewall enabled
Date: Sat, 25 Nov 2023 17:07:14 +0000
Message-ID: <269944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269944
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `networking.firewall.enable` is `true` and the keepalived service is enabled (using option [services.keepalived.enable](https://search.nixos.org/options?channel=23.05&show=services.keepalived.enable&from=0&size=50&sort=relevance&type=packages&query=keepalived)) the service doesn't work because the VRRP an AH[1] packets are dropped.

[1] If authentication is used

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable firewall (`networking.firewall.enable = true;`)
2. Enable keepalived (`services.keepalived.enable = true;`)
3. Setup the keepalived service between two different machines
4. Check that both of them have the floating IP

### Expected behavior
Only one machine should have the floating IP.

### Additional context
There is a test of keepalived that changes firewall rules in order to work properly (except that authentication doesn't work).
But instead of doing it manually, I suggest adding an option to the keeepalived module (i.e. add `services.keepalived.openFirewall` option) that by default is true. The iptables commands are:
```
iptables -I nixos-fw -p vrrp -d 224.0.0.18 -j ACCEPT
iptables -I nixos-fw -p ah  -d 224.0.0.18 -j ACCEPT 
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.20230903.da5adce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/p9pbggajq6ykf2jdgsl33rw081mj68z4-source`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269944
