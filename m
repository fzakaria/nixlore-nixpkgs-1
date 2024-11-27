From: "JustWhateverIOnlyWantBetterCodeView" <JustWhateverIOnlyWantBetterCodeView@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default firewall blocks guest-to-guest communication in libvirt
Date: Wed, 27 Nov 2024 10:11:49 +0000
Message-ID: <359541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359541
X-GitHub-Login: JustWhateverIOnlyWantBetterCodeView
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Default firewall rules block guest-to-guest communication in libvirt.

I'm not sure if that behaviour is intended as I don't understand rpfilter. But I don't think nixos's firewall should behave like this by default. Because of that anyone trying to use guest-to-guest communication would have to spend some time debugging, or, hopefully, they find this issue.

## Steps To Reproduce

Just enabling `networking.firewall.enable = true`.
To fully reproduce you would need to create 2 VMs using virsh/virt-manager and bridge network without NAT. Add both VMs to the network, configure interfaces on both, and test connection with `ping`.
I can add more step-by-step instructions if that's needed.

## Additional context

The culprit is `networking.firewall.checkReversePath` setting it to `"loose"` resolves the problem.

It's the same with iptables and nftables.

## Metadata

```
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60-hardened1, NixOS, 24.05 (Uakari), 24.05.6668.e8c38b73aeb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(nix): `""`
 - channels(root): `"home-manager-24.05.tar.gz, home-manager-unstable, nixos-24.05, nixos-hardware, nixos-unstable, nur, plasma-manager-5-5.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

## Notify maintainers

@duament 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359541
