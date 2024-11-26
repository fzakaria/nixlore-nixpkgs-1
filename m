From: "Cammymoop" <Cammymoop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hp-setup cannot find printers using avahi because -k flag removed when built without gdbm
Date: Tue, 26 Nov 2024 22:49:33 +0000
Message-ID: <359449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359449
X-GitHub-Login: Cammymoop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

hp-setup can use avahi-browse to find printers which avoids using ephemeral ports, which is why you basically need to disable the firewall entirely in order to use it [ref](https://forums.opensuse.org/t/configuring-the-firewall-so-that-hp-setup-can-find-network-printers/140894/44). But the avahi-browse provided by nixpkgs is built without gdbm support so it can't recognize the -k (--no-db-lookup) flag that hplip tries to call it with.
See: hplip/base/avahi.py `p = Popen(['avahi-browse', '-kprt', '_printer._tcp'], stdout=PIPE)`

## Steps To Reproduce

Steps to reproduce the behavior:

0. have a network capable hp printer on and connected to your LAN
1. with hplipWithPlugins package (need to allowUnfree for nix shell) run `sudo hp-setup -u`
2. in the GUI window, select "Network/Ethernet/Wireless network" and expand advanced options
3. change Network discovery method to "Avahi" and click next
`avahi-browse: invalid option -- 'k'`

## Expected behavior

Using Avahi as the discovery method doesn't produce an error.

## Screenshots

## Additional context

Arguably this is a bug in avahi-browse, but perhaps patching hplip to not pass the -k flag could also resolve the error?

I tested hp-setup from a build using `nix develop nixpkgs#hplipWithPlugin`. In my case, with my HP Smart Tank 6000, it isn't advertising `_printer._tcp` in mDNS for some reason, so for testing I had it ask avahi for `_ipp._tcp` instead. It also fails to find the correct model in the data file even though it could succeed if it used the uri it correctly generated instead of the model name which has an extra "hp_" at the start.

After removing the k flag and those 2 tweaks though, it was able to find and add my printer correctly.

Also passing my printer's IP address to hp-setup from nixpkgs 24.05 or unstable with no changes doesn't run into any issues at all and adds it correctly. It must handle getting the info from the data file better on that code path. So I can work around by just using avahi-browse directly to get the IP and passing that through to hp-setup in "interactive" mode.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.6529.9256f7c71a19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

avahi: @lovek323 @globin
hplip: @ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359449
