From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: added nftables support
Date: Wed, 30 Sep 2026 08:27:47 +0000
Message-ID: <364313.r5363554701@nixpkgs.nixlore.dev>
In-Reply-To: <364313@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313#pullrequestreview-5363554701
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I run zapret on nftables with a hand-written table (`configureFirewall = false`), so I applied this PR's diff to zapret.nix at e158d9e (identical to master's) and tested it in NixOS VMs. As it stands the nftables path can't be reached yet, and the iptables path breaks for UDP port ranges in a way that leaves the host without a firewall. With the three changes below, both paths work in the VMs.

1. **The nftables assertion is still there.** With `networking.nftables.enable = true`, evaluation still stops at ``You need to manually configure you firewall for Zapret service when using nftables.`` ([L157](https://github.com/NixOS/nixpkgs/blob/977f4abae0a7c784489f25853bf99d8f657e0f35/nixos/modules/services/networking/zapret.nix#L157)), which @Nishimara pointed out in December 2024. Now that the module generates nftables rules, it can go. It's outside the diff, so there's no inline suggestion for it.
2. **`family` is missing** from the table, so the next error is ``The option `networking.nftables.tables.zapret.family' was accessed but has no value defined``. Inline suggestion: `inet`.
3. **The iptables branch now gets `-` ranges.** The `:` → `-` replacement sits in the `let` shared by both branches, so with `udpPorts = [ "50000:50099" ]` (the option's example format) the rule becomes `--dports 50000-50099`, which iptables rejects: ``invalid port/service `50000-50099' specified``. The firewall start script runs with `-e` and hooks `nixos-fw` into INPUT only after `extraCommands` (a failed reload runs the stop script instead), so firewall.service fails and the host is left unfiltered. The inline suggestion keeps `:` for iptables; the nftables side is right as is (`nft -c` accepts `{ 50000-50099,1234 }` and rejects the `:` form).
4. treefmt: nixfmt only changes the `udpPorts` line.

The VM test: a server VM with nginx on 80 and 443, and clients with `udpSupport = true` and `udpPorts = [ "50000:50099" ]`, each making 3 requests to each port. "Closed port" is a listener on a port the client's firewall doesn't open, probed from the server.

| client | firewall | closed port reachable | zapret rule on TCP/443 |
|---|---|---|---|
| master module, iptables | active | no | 12 packets queued |
| this PR, iptables | failed: ``invalid port/service `50000-50099' specified`` | **yes** | 12 packets queued |
| PR + 1–3, iptables | active | no | 12 packets queued |
| PR + 1–3, nftables | active, UDP rule loaded | not tested | 15 of 27 packets queued |

No sysctl is needed for the `ct original packets` match: nftables turns conntrack accounting on when such a rule is loaded (`nft_ct.c`, as `xt_connbytes` does for iptables), and in the VM `net.netfilter.nf_conntrack_acct` was 1 with no sysctl set.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
