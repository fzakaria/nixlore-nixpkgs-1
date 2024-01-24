From: "talanis85" <talanis85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: retroarch: Wrapper for individual cores not working
Date: Wed, 24 Jan 2024 21:40:15 +0000
Message-ID: <283609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283609
X-GitHub-Login: talanis85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Seems like the wrapper in the installPhase `mkLibretroCore` is broken. When I build an individual core, like e.g. `libretro.bsnes-mercury`, the wrapper contains an additional argument that is always "installPhase". This is interpreted by retroarch as if you want to open a rom file called "installPhase", so you effectively are unable to supply a rom file via the arguments.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p libretro.bsnes-mercury`
2. `retroarch-bsnes-mercury-accuracy <romfile> -v`

Results in retroarch trying to load a content file called "installPhase".

### Expected behavior
Should run retroarch with core bsnes-mercury-accuracy loading the given rom file.

### Notify maintainers
@aanderse @edwtjo @MP2E @thiagokokada

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.1494.b4372c4924d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(philip): `"nixpkgs"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/home/philip/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283609
