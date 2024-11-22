From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `talosctl cluster create --provisioner qemu` stuck at "waiting for API"
Date: Fri, 22 Nov 2024 16:35:13 +0000
Message-ID: <358185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358185
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. `sudo -E talosctl cluster create --provisioner qemu --extra-uefi-search-paths /nix/store/2g4hqgl1sia9qa1ndj4pqwss9w6aakj0-OVMF-202408.01-fd/FV`
```
validating CIDR and reserving IPs
generating PKI and tokens
creating state directory in "/home/bbigras/.talos/clusters/talos-default"
creating network talos-default
creating load balancer
creating dhcpd
creating controlplane nodes
creating worker nodes
renamed talosconfig context "talos-default" -> "talos-default-2"
waiting for API
bootstrap error: 3 error(s) occurred:
        rpc error: code = DeadlineExceeded desc = received context error while waiting for new LB policy update: context deadline exceeded
        rpc error: code = Unavailable desc = connection error: desc = "transport: Error while dialing: dial tcp 10.5.0.2:50000: connect: no route to host"
        timeout
```
## Expected behavior

## Screenshots

## Additional context

There's a comment from @nazarewk https://github.com/siderolabs/talos/issues/5548#issuecomment-1768643751 that
`networking.firewall.enable = false;` should help but it doesn't seem to fix it for me.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240527-0b91a4b`
 - nixpkgs: `/run/current-system/nixpkgs`

## Notify maintainers

@flokli

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358185
