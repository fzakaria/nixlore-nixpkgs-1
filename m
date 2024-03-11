From: "JosephPelletier" <JosephPelletier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.wireguard.interfaces.<name>.ips only first ip has working route
Date: Mon, 11 Mar 2024 11:36:35 +0000
Message-ID: <294953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294953
X-GitHub-Login: JosephPelletier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`networking.wireguard.interfaces.<name>.ips` is a string array representing ips to be added to the wireguard interface. Only first IP is fully functional. Due to improper ip routes set up, only the first address listed may ping or connect to its corresponding peer.

### Steps To Reproduce
1: configure two peers on an interface with two separate subnets
2: list the ip/subnet-mask in `networking.wireguard.interfaces.<name>.ips`
3: attempt to ping the second ip, verify that the fist one can be pingged
4: reverse the list at `networking.wireguard.interfaces.<name>.ips`, rebuild, and repeat step 3
-- optionally:
5: configure src on both interfaces like so `ip route change 10.0.1.0/24 dev wg0 src 10.0.1.22 ` _chang the IPs and interface name to match your configuration_
6: repeat step 3 observing that both now work

### Expected behavior
ip routes would work for all configured ips

### Additional context
all ips appear when doing `# ip addr`, and all appear in `# ip route`, but do not specify src <src ip> or `proto kernel` as the when configured with `# ip addr`

The issue can be resolved manually by using the `ip addr del` command to delete the ips and using `ip addr add` re-add them
or by changing the route that is not working by specifying src, like this `ip route change 10.0.1.0/24 dev wg0 src 10.0.1.22 `

### Notify maintainers
@pennae @grahamc

### Metadata
```console
[root@sysnix:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.5097.880992dcc006`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294953
