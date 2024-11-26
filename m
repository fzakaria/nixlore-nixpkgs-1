From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: updated `magic-vlsi` doesn't include "minimum.tech" initialization file
Date: Tue, 26 Nov 2024 15:46:08 +0000
Message-ID: <359320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359320
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The last update of `magic-vlsi` does not include the `minimum.tech` initialization file required to run many scripts. Other files in the directory `$out/lib/magic/sys/` are also missing compared to before.

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix shell nixpkgs#magic-vlsi
2. magic -dnull -noconsole

The last command produces the fillowing error:
```bash
Magic 8.3 revision 497 - Compiled on Tue Nov 12 13:02:30 UTC 2024.
Starting magic under Tcl interpreter
Using the terminal as the console.
Using NULL graphics device.
Could not find file 'minimum.tech' in any of these directories:
         . $CAD_ROOT/magic/sys $CAD_ROOT/magic/sys/current
Cannot load technology "minimum" for initialization
```
and causes an exception in previously working scripts.

## Expected behavior

I expect the program not to cause an exception and to work as 8.3.486 did
```bash
magic -dnull -noconsole

Magic 8.3 revision 465 - Compiled on Mon Nov  4 08:04:00 UTC 2024.
Starting magic under Tcl interpreter
Using the terminal as the console.
Using NULL graphics device.
Processing system .magicrc file
Using technology "minimum", version 0.0
% 
```
## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.6463.83fb6c028368`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(beffa): `""`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@thoughtpolice @AndersonTorres

ZHF: #352882

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359320
