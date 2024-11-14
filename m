From: "MdotAmaan" <MdotAmaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bambu Studio / OrcaSlicer cannot find printers on local network
Date: Thu, 14 Nov 2024 05:08:38 +0000
Message-ID: <355821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355821
X-GitHub-Login: MdotAmaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install Orcaslicer / Bambustudio from nixpkgs
2. Set Bambu printer to LAN only
3. Attempt to add the printer to the slicer

## Expected behavior

The printer should show up under "Other Device"

## Additional context

This appears to be due to the firewall. [Here's a list of the ports the Bambu printers need](https://wiki.bambulab.com/en/general/printer-network-ports). Adding this to my nix config appears to solve the problem
```
    networking.firewall.extraCommands = ''
    iptables -I INPUT -m pkttype --pkt-type multicast -j ACCEPT
    iptables -A INPUT -m pkttype --pkt-type multicast -j ACCEPT
    iptables -I INPUT -p udp -m udp --match multiport --dports 1990,2021 -j ACCEPT
    '';
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
```
## Notify maintainers

@zhaofengli @pinpox

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355821
